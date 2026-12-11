Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A17606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pZ8U4o2G
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B67A742DDA;
	Fri, 11 Dec 2026 19:30:38 +0100 (CET)
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com
 [209.85.216.45])
 by mails.dpdk.org (Postfix) with ESMTPS id 2A09542D7B
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:34 +0100 (CET)
Received: by mail-pj1-f45.google.com with SMTP id
 98e67ed59e1d1-3b439e37813so615628a91.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013832;
 x=1797618632; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NAVlIORojHbYRtzy3cCwRNa2oaxj3m0OJoVy85T3efI=;
 b=pZ8U4o2Ghy0QG6d7LEofb2EURL9ZvdzChsgcMM6xr7K5V9qydpYdtp6V/tccZuMMbs
 x/oCBO404SlkBXS2tWO24Q8Z6fHnnS4KWoAg9Bb0Bhimdt73Vl4+3K0ENAGL2tNz0dav
 yw+6h36X7HAanPAzEe3P+3HbeQQHNjRrbgXk9G59GY4duUw+MkpmXwK16pi2ToaNA0rg
 ob0zkEgLeoAVlbJWhcNkDlT3wjOYqgFxFMlWLlYEI0Cz5UWDLFQ0860/8ujKQ4fM6dZo
 vWZ88xEX4yH8Fp70coVUxwEIdoWDADgGri7SOLpeucO4wVuWnN9EYrnDe9rbyxxbpIGL
 GJ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013832; x=1797618632;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NAVlIORojHbYRtzy3cCwRNa2oaxj3m0OJoVy85T3efI=;
 b=Pmbz7dTGZtC7/wvkXNvOt4ciI9+hwhtPwmpiLPccipBZtJ6VEUDKE/OIbTBRGhN9wQ
 AqLPX354U2jt7/Ede6VT4VOcWsfHY97OXaLv/u+dJpCxHS4sdvm2KaNzpYOYIxolOtgv
 iNtGMKrMrNScAFeisfmeOafbrkoV1iwCO8epgKDR49v8G4uKnJgyqPPj+8iW4PLM60yL
 RGb6o5DWybouxYe/ofBKvNBNzOUkm6M3PjasNOslw1i9KnyJ0sd8uXpZ8nin+0l/6aRV
 16ASkuwWte+SSXpyhHWD+Z/y/T9JdX6aGkq72MzqO8MZHRnNM14EiWHNtPFBZV6a2ysV
 zx+g==
X-Gm-Message-State: AB4q+uFLt4GKJ+ekOydIch8hb1X5g1NlaCVzMV/gV9nKKkNTZI10tZbm
 aZeVTL2yeyW+L+IJKfRM4JWRtcCKd3HHzVUVXeRRB7C6JF7Aqw+JISfhBt8dT6pagPAQdpM7oFd
 pvYQ366w=
X-Gm-Gg: AZFdTZfEZwf4LfXUCwNRwuIAdBd8rTZKYNjXEqP/qGlMgHmNvFBSyQj8NehGZIa2usr
 wAa8Sa5Js421DbMQ5DyPFa8u8Gvyqxu1XV78sXuFgIt+71Tu9GuthrSLINav7PWz+DlST0Aks+Z
 rQtKJSSUgzM6Ef1zPF009fy0ULjHFqZK0L9mp/C3qA8YegKEyva+8Ptj2ASjCtyGLkJCZBf9Sj2
 1Vesq6iO842kGJeTGU6KIHPtz+sMgrXj+rC9LSXb10TwlU4vUvIGVOUTNQTbH9zfvQ4C+9/2oXx
 3tJibPZO5wffcvcqNdm2qjXuP+LAYrnoq7lUePopU/TfpI5WSNiQA/opG0AItkcg/Bp6sp1KZFR
 aqfC1yiQiLQ7vvv2PhUA28th1Voyyauu/T1jncR1WRwVhCL+oyGjMQL555G4o87UWGEW3dXRESP
 vTGQokghBLY0r7GJNnUxL3kPEFOEWFKd+tABp2Pt8fXHlTpThp3+hvbr4TfXkKV7SWgo00nY7eP
 AxiErwEhAZyZxtr8HClSFTjLFXhNpRPKrqe23kaUM82dob7RsZ29EeLi1K+pub/aVuy6xLsUF4W
 W5FWDFBAg5ihRa30XzHEoLSiMas9htxit/V/XSQ6zCFnOLpqwpuoSHk+gvtFYSBanka7
X-Received: by 2002:a17:90b:1c83:b0:3b8:adaf:db02 with SMTP id
 98e67ed59e1d1-3b8ba1c72d9mr2492227a91.6.1797013832509; 
 Fri, 11 Dec 2026 10:30:32 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:31 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jie Liu <liujie5@linkdatatechnology.com>
Subject: [PATCH 13/19] net/sxe2: remove redundant flow argument checks
Date: Fri, 11 Dec 2026 10:28:41 -0800
Message-ID: <20261211183019.955767-14-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211183019.955767-1-stephen@networkplumber.org>
References: <20261211183019.955767-1-stephen@networkplumber.org>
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

The checking of flow API args is now done in ethdev.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/sxe2/sxe2_flow.c | 35 -----------------------------------
 1 file changed, 35 deletions(-)

diff --git a/drivers/net/sxe2/sxe2_flow.c b/drivers/net/sxe2/sxe2_flow.c
index 87ebb3ffde..8072494a8a 100644
--- a/drivers/net/sxe2/sxe2_flow.c
+++ b/drivers/net/sxe2/sxe2_flow.c
@@ -13,37 +13,6 @@
 #include "sxe2_flow_public.h"
 #include "sxe2_common_log.h"
 
-static int32_t sxe2_check_para(const struct rte_flow_attr *attr,
-			   const struct rte_flow_item pattern[],
-			   const struct rte_flow_action actions[],
-			   struct rte_flow_error *error)
-{
-	int32_t ret = 0;
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				NULL, "NULL pattern.");
-		ret = -rte_errno;
-		goto l_end;
-	}
-
-	if (!actions) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				NULL, "NULL action.");
-		ret = -rte_errno;
-		goto l_end;
-	}
-
-	if (!attr) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ATTR,
-				NULL, "NULL attribute.");
-		ret = -rte_errno;
-		goto l_end;
-	}
-
-l_end:
-	return ret;
-}
-
 static int32_t sxe2_flow_valid_attr(const struct rte_flow_attr *attr, struct rte_flow_error *error)
 {
 	int32_t ret = 0;
@@ -877,10 +846,6 @@ static int32_t sxe2_flow_validate_with_flow(struct rte_eth_dev *dev,
 	int32_t ret = 0;
 	struct sxe2_flow *flow = NULL;
 
-	ret = sxe2_check_para(attr, pattern, actions, error);
-	if (ret != 0)
-		goto l_end;
-
 	ret = sxe2_flow_valid_attr(attr, error);
 	if (ret != 0)
 		goto l_end;
-- 
2.53.0


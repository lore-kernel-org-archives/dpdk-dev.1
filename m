Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3C8606A32C
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iNmdifti
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id B845040B4D;
	Thu, 17 Dec 2026 21:29:06 +0100 (CET)
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com
 [IPv6:2607:f8b0:4864:20::436])
 by mails.dpdk.org (Postfix) with ESMTPS id 2BDFB40697
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:29:00 +0100 (CET)
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8dfbecb6b2eso556801b3a.3
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539339;
 x=1798144139; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vAGdsdvmk9b+e9GFiqObE1EzlSxkuvGKDbBTC+067/4=;
 b=iNmdiftiLgYyHbW0a/uv1spzjVNAjanSPBbuekltUDkxEZh3+ZAb5rYYD8iF4J5ii4
 c/rCuoE1ahRA8aM/MrKDPrbyGKVxsjHKXlNoAqs6CKTuN+uWfBkmpwcHnzuX8f5utobW
 E0qCQXlmPdOCrSU1APDSdP53tIiYOcf/uhmgY7+DluDmer82KL8U8h1EV1tCPkaQAM6d
 oDpR+VdAYIPoXXbZ/ziTnxci9o6P7sgditMFQwlbpAi1JOgAa+K2ij/pwNO4FnJsvF2t
 3WwcaaM1060JmVBDGl8UZmR5LsYZLOm5y+AXGqwVn9XPZYYSY2gF+18IPfPXDRafUnMb
 JkcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539339; x=1798144139;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vAGdsdvmk9b+e9GFiqObE1EzlSxkuvGKDbBTC+067/4=;
 b=PFQ2HvE/ol/kcO3t+ZWVpDqTH1+T5u73kaOlSA3ZGb4Zw/xDCFnmSt7Zsg0qW3A2oe
 0GKUyjTc7f7wjqFSPNeY1A4pTxsLBCFLccvFM9T8kUzcjGAD9Bmue/1p+GvG5xKIWnyr
 IRdwG0FGejENVG03vHifRG5wn4WvBO1l+WUJOrasu6JaDzdztMhQ5jX5LnsXS5o3BIbc
 IX4mjwGHYucqMKlHWyMEQb6FrTEdLeaL3BSsAvtbOAK903CDQmgLSxX/Wgw3Vxu0q820
 1PxQfGIuf5Xgy5gYKZkiDsZVaxO4sp1RtSQBbsXpqyiT2TsSdvKXyOsE2Ja8+PMEL8xD
 DqWw==
X-Gm-Message-State: AB4q+uF6SzYBY5o9qvBhz8nqmLcHvTWdrvqt01c1GRpO4o9ic6RMYvDo
 x0SwAp5CNp9rKlcXOYCpuMT7FrqNLNtMKEvuAapYLTQSHT2Fi6csdHS3bkeQzFbL/lLReUN8KoJ
 uLKkUhhg=
X-Gm-Gg: AZFdTZfvGKufTKJ1LJbsWQ4XlGPC72GRzRc8a0TwUfUm6cli7fzVvweaW+bMOzDLuNF
 enPTCjhpwzIJOXKHTfJMD+PjfPK1qj3si/+OXes2C/avDXA1dUbneasFepIWF2gsb1Ih8ReQZz8
 EDeVA7aew9/DWAA/whmmCiIQpzeqmR28ups+yBbmYFMCPjiG967pZlMR0d6OsoNhQ3Nd8gyfgfM
 L6DsTOgJsGQ+AGk2KU8CIIkoIyf7BlkCH8gHbJE5svUeTRT9Ncm+KZ7WhkigrPXKkH5h7hw7BrS
 ldYKSTpnJyaqxAS0I0jbRY3fL0IeF+vDD76U0thzotPwZsgGJ3ZCe+CG2ajhnzPYO6Cyyvyyxzn
 ndSpY657M17mMytKM3U761yxkcMsC6uJVdWBn3wA1JulsUZpfulFxlqP6cSOdOQcYXkaTMzYopg
 WX9w5vbqIeNqzGmN4sl2RAnZE7y3U4cLL/2gkRrThrTFhbUqDKfurh+UHTIIMJedi4g4i0PXieF
 ++ikto+C+UdIrSPaNLp4tbxqMkKQSNkzOTEIT+Ir/c9acRtv/nwxXywxd1xZh5GLGxG4Uy7xHq6
 ez1A926E7Joh9Fp4V4G2pyvUr2hsoqI6digxWtuhDhESHsIcZ9CM4VvfHIP/u6AVApKISyftxTI
 n11OU1LkB2KWolg==
X-Received: by 2002:a05:6a00:a12:b0:8e1:40a4:f0fa with SMTP id
 d2e1a72fcca58-8f210617791mr2452039b3a.23.1797539338659; 
 Thu, 17 Dec 2026 12:28:58 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.28.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:28:58 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Junlong Wang <wang.junlong1@zte.com.cn>, Ming Ran <ran.ming@zte.com.cn>
Subject: [PATCH v2 13/22] net/zxdh: remove redundant flow argument checks
Date: Thu, 17 Dec 2026 12:27:25 -0800
Message-ID: <20261217202845.1535754-14-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217202845.1535754-1-stephen@networkplumber.org>
References: <20261211183019.955767-1-stephen@networkplumber.org>
 <20261217202845.1535754-1-stephen@networkplumber.org>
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
 drivers/net/zxdh/zxdh_flow.c | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/drivers/net/zxdh/zxdh_flow.c b/drivers/net/zxdh/zxdh_flow.c
index 56ac34c6e3..f24f843a54 100644
--- a/drivers/net/zxdh/zxdh_flow.c
+++ b/drivers/net/zxdh/zxdh_flow.c
@@ -304,25 +304,6 @@ zxdh_flow_validate(struct rte_eth_dev *dev,
 {
 	struct dh_flow_engine *flow_engine = NULL;
 
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				   NULL, "NULL pattern.");
-		return -rte_errno;
-	}
-
-	if (!actions) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				   NULL, "NULL action.");
-		return -rte_errno;
-	}
-
-	if (!attr) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL, "NULL attribute.");
-		return -rte_errno;
-	}
 	flow_engine = zxdh_get_flow_engine(dev);
 	if (flow_engine == NULL || flow_engine->parse_pattern_action == NULL) {
 		rte_flow_error_set(error, EINVAL,
-- 
2.53.0


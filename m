Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92587606A32C
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=t+fJhW7B
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 97D1D40B94;
	Thu, 17 Dec 2026 21:29:07 +0100 (CET)
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com
 [IPv6:2607:f8b0:4864:20::436])
 by mails.dpdk.org (Postfix) with ESMTPS id DFFB8406A4
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:29:00 +0100 (CET)
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8e292a53ff5so584966b3a.0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539339;
 x=1798144139; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qJHpGtb+PzH2wKht8M/XmTytQUvvEViSxSczcQdz9oI=;
 b=t+fJhW7Bl+LLArDG16cA9zJLBXy0yv1wIhOIc6QTlPRWQXkbMaMxrZDbLwcje9HJlv
 9T5IXCTm9fAkQVgtdpXDXKVKf04vpEqowLPQmEHmqPG4d3H1LAxUY8AE4F4OUa0khJPy
 IynJdQwalMF8psdWnLsHbIIjXHRaO/3nvPnCXo6ULwZlYG5W2lRSo1iwx9w6DDIg7KdX
 yq1vr9IdQIKTVnGKw9lFvk3U7JjvV13jhashaCdyLeW1uhv5Hkyfv/nTNXWIn3Y4x0cA
 o9pYC2oIEzJjYDbmYsLoOfdv9e+9ZOIaIGF+lmh9YNq/jMOVhGCciDokg4kJnPZcnsFa
 EoDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539339; x=1798144139;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qJHpGtb+PzH2wKht8M/XmTytQUvvEViSxSczcQdz9oI=;
 b=KWuYwfjmP7gpL3QzH8+3ZXA0+jbVvfdureovAH4Qh7Akxd1lu1QYWYHNca/9DCYr24
 yiCblg0SW5SN6cXUQiG6N0Ytw/rA5so899pns6q7XCLfeY86fvX3dPsQXpTbL9TBMDnP
 y/Ob37ibV02y7A7807JONuf3yI6wsF498bk07jcA3ZbbSy7gCKFPpEYbzb6S5JGEGFf7
 AtQ8A+UN8adNlNLHxbD2N3Y3xZ3FPSBQnICMZAVhTOc8knkmsr7ru/ynFwb7P2SoM8up
 klIfYakg1fqt0WxBrY4pSVI4qn055dHa+eA03zCVQqxxXsXTcw/AR9RGZsBPD/fNBEKr
 BtJg==
X-Gm-Message-State: AB4q+uHIlppgFnNzhHIC+88M7yVYno3nknprVhoOZdK8lNjAIcBceMh/
 3IiqNz+v5oNe6VB2IGKeQGJBEuv2sYIkPA+80eico9y6bnNnM8RjUeABLVOuJFR9i7iTpUmIXUf
 qXxaLSBI=
X-Gm-Gg: AZFdTZeAPm4AL1dNcJU0YxeVb3P3E3FkU6pEOC9wX1M5IuKoJlnHGOtoWCTrltdXtmP
 EhDSoCIyqE+crQo2ybWFRh0ybqWx0rxywVbxvf+cXBYjIpL3BQGF9H6GSKcCYzJDiwXwiGVDf4j
 B3itKDX0QAbZsJGjJTQW2Y219ad+UXj4RyINJ7XajhWA9GRh4iIahpUaWatxKkPM8K2srjfbk5e
 bD2wiMaFqIw3x/bfILcNTL0bH5Ry/iC8CRvqpYp4tYignfBMj44Ce+n4JxWmUXWxtBPKhUtn8DI
 2PAeKyyY0vUcNmJCS8W3LJMC1WuGGQ5SZ4u1+loYoGhrk8e9eudVYebxJNKRJaNGhGFJdhwEBun
 Ste2roJWKyN1YkQVDtjSDVmRbACiC4zzTEPbE0w5oU1sN5sMeDr50B15g/1l6PmFiXILLMfnJxp
 mpcMabZaQ1yn4x/nHABYX5ovA/2mlaIiMYlytJeALeS439K1LkhnuGQ1ENRUPy0SwELJsb8cQ54
 TMchKLP3F59GQjBmbqjNsRrEuGEOEcN+vAmIkA2jIRpZTEWYwSL0lOmpee+Yn6sLOIpwO3wxX3X
 IowAa4A/NXJuqcsEIkFh43nAYqqzdgaVruR2RcnwIitFnFWgVojh/yEnkAG/0PUhrVr/AgbaDj6
 XxOURYN3GyptJ6A==
X-Received: by 2002:a05:6a00:4517:b0:8e3:8263:7cd0 with SMTP id
 d2e1a72fcca58-8f211318432mr2361957b3a.14.1797539339371; 
 Thu, 17 Dec 2026 12:28:59 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.28.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:28:59 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Feifei Wang <wangfeifei40@huawei.com>
Subject: [PATCH v2 14/22] net/hinic3: remove redundant flow argument checks
Date: Thu, 17 Dec 2026 12:27:26 -0800
Message-ID: <20261217202845.1535754-15-stephen@networkplumber.org>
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
 drivers/net/hinic3/hinic3_flow.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/net/hinic3/hinic3_flow.c b/drivers/net/hinic3/hinic3_flow.c
index 5c255619e3..6acd127d27 100644
--- a/drivers/net/hinic3/hinic3_flow.c
+++ b/drivers/net/hinic3/hinic3_flow.c
@@ -1149,13 +1149,6 @@ hinic3_flow_parse(struct rte_eth_dev *dev, const struct rte_flow_attr *attr,
 	hinic3_parse_filter_t parse_filter;
 	uint32_t pattern_num = 0;
 	int ret = 0;
-	/* Check whether the parameter is valid. */
-	if (!pattern || !actions || !attr) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
-				   "NULL param.");
-		return -rte_errno;
-	}
 
 	while ((pattern + pattern_num)->type != RTE_FLOW_ITEM_TYPE_END) {
 		pattern_num++;
-- 
2.53.0


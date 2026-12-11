Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A52606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EuNpieNp
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4CBDF42E6C;
	Fri, 11 Dec 2026 19:30:44 +0100 (CET)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by mails.dpdk.org (Postfix) with ESMTPS id 191C242D83
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:40 +0100 (CET)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b405d8f1cfso714413a91.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013838;
 x=1797618638; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NxtpdsX+rpgso9rOI2G5IH+qs3JHKvqP2bMX2HKPqNY=;
 b=EuNpieNp8Z78eH/J2Sz1Wuzrtd+qjqLMO9Z5f5Grzzgw+3FGFcmSNhPlLvRcSBxXrr
 6gr+WEH15ekSnJToXBN1Sk7kKou/E2nfNBt5Bep4nc+mOoYOyrOeb0r6K7yQjkB0w83Y
 qkpKKhrLVU7XMu0nrk49OcXTRIALCeRZmEiccpB1Nz5dJt6w1b4Qq7WZUqX2NrrwvM9m
 K4umLDGUi+cBenXULLFTC0xJOBieiA2xzPHW5ksdenr9/STdgNdftJxr4ZmMr63HbREe
 epG/bnSSJgg/kLCPjj0Ozq53g8n0DpeSLupC4bF2Yma+QIgf1JebP+WKFiWEOx+aWOKf
 ttqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013838; x=1797618638;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NxtpdsX+rpgso9rOI2G5IH+qs3JHKvqP2bMX2HKPqNY=;
 b=kEkEZl1OlY3QllZ7L/w9omG3HRnLUmQKLUUyDBIF03CSVgbhiEJtBskEr5o84aF/jP
 nKiCDELU9jFrRt/4N03ox3CuOuTfE/t86QOwilej8FkbpT9ZtQO8atEIyB9K23KTFG3o
 ggbB1IaBoWIl9V9XV+cQl+RkSIn+zQRV3Jhc7IkTCNc0oUvRq8WpI8+AbSnVe8TgH/OF
 AQ9drFb9mb1ryOQ4e7Zfju57u7Djh6dHWbC49xgeo3J7twZl0TROP0LXoieWQgJ+/xgT
 WokHtGc4ThKsn/O+ONNGyFxxTXtmq4BtGx5LFFGsU4HzB0LUJdGQv1ZjRrq3lSOXZgUY
 9G6A==
X-Gm-Message-State: AB4q+uFqw+EZi1QlnY5DhYOj306DlS8pNvl2gMyX6utKQHjuZ9hCZ9oN
 hAct3aWfsskEvQSJ1goqG9HkikxXLmA4bWEyCKzC5bwWc+aDYdpm1a3kx2Ea9w2WDXgp13jBZ+T
 lFxyK
X-Gm-Gg: AZFdTZcTPyNcfQNFN4pE7eNcgGdgtHe4V5aIsT5sLpY9TKa81RlxIaIdzQ7UGkDwMmE
 lD845VZ36u5oPzBSYmVGZZQS55+fw9dQABuLiMCIsxk0Uvja25AzjgSkpM/B83bUxolBgNzxBRX
 rAQs9s1DAkOX0E/HVKvfCAX8snOmgBJwkcOm2Jl2dBqX+LGgiNITWe4PtsCLAVrce2tVFGmLitE
 wy3YbGu8TV6cEMFud69llVB7nOGHcqbLTu7dRQUjuDgx1EWfPbN7CSA+7nwSKfRaDa2MZx3Zl7y
 qQGUe+guJyCXPh1OBiqRj1OpNxtKVulp7jthpFOUCAE4L3E7NdPwJ/HPx0aytvgIM7/DxUYWTVI
 g0yByyKI7R/vHw1azIJT7ipEbS8rrz13abfP3Y9iEhcAudOkLWDLOX3dtrAL3tn3JNCu48uIchG
 uMU7AmzMUhoD+yWsh8SjMgXF8ULGb8wak4f69MEl6ShvRd9f992TpeepxIH92piYbSy/AQMEYK5
 ZsuqOLhoWpZKDCdanGN4okkgxAVoHupi9lMbsVBx+e06LACLWqI4VqFSwxXcBANCp/eDTWXqJLT
 0wCML/JzJMtCaexp7t/w2JpIkez8m7Lv4Ux4ffDPo0ucuilYeeufIh1EG0i9uIUIbrJZ
X-Received: by 2002:a17:90b:568d:b0:3ab:9c73:12e with SMTP id
 98e67ed59e1d1-3b8ba1c7245mr2985865a91.6.1797013837195; 
 Fri, 11 Dec 2026 10:30:37 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:36 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Liron Himi <lironh@marvell.com>
Subject: [PATCH 19/19] net/mvpp2: remove redundant flow argument check
Date: Fri, 11 Dec 2026 10:28:47 -0800
Message-ID: <20261211183019.955767-20-stephen@networkplumber.org>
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
 drivers/net/mvpp2/mrvl_flow.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/net/mvpp2/mrvl_flow.c b/drivers/net/mvpp2/mrvl_flow.c
index 9932e28edc..77377590c0 100644
--- a/drivers/net/mvpp2/mrvl_flow.c
+++ b/drivers/net/mvpp2/mrvl_flow.c
@@ -1364,12 +1364,6 @@ mrvl_flow_parse_attr(struct mrvl_priv *priv __rte_unused,
 		     struct rte_flow *flow __rte_unused,
 		     struct rte_flow_error *error)
 {
-	if (!attr) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL, "NULL attribute");
-		return -rte_errno;
-	}
-
 	if (attr->group) {
 		rte_flow_error_set(error, ENOTSUP,
 				   RTE_FLOW_ERROR_TYPE_ATTR_GROUP, NULL,
-- 
2.53.0


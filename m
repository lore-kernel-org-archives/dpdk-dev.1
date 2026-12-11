Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4F6606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pRxModz0
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3283442D80;
	Fri, 11 Dec 2026 19:30:36 +0100 (CET)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by mails.dpdk.org (Postfix) with ESMTPS id 8379B42DB4
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:31 +0100 (CET)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8e0aee413c2so556750b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013830;
 x=1797618630; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vAGdsdvmk9b+e9GFiqObE1EzlSxkuvGKDbBTC+067/4=;
 b=pRxModz0Xcd3XphDHYR+puIK7Jzt2QgU4TxL5J5uF4jENvepGtdt9m6ovogTNKOh5W
 2o89nM9muwbnwq2RXTWcq0ZY/UJ1HLTv/uiyRBjgW+2DXSf6rD6Rdjjd6ul2rdj07uIg
 lT2QnagRoYTMleJA0vwMdjnwStFzwGwZnXDIwaqk+unkeTGKM2gkyKoSLEs8XVl9GYj5
 ZrELiPt3UhPXW8Hc2dQjgz9driyk/v987q0kpUSBtMrbkQY5X5Val7ry/Z20aQ+j3ygP
 xLhqr6nDn5+YVaBm73EqlxaHezJNZ2tefStZEDu0y7MzcDdcvA9yOr91f6z1G122XaZY
 1GSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013830; x=1797618630;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vAGdsdvmk9b+e9GFiqObE1EzlSxkuvGKDbBTC+067/4=;
 b=xv2E3GJntA74qp2SDLBU3l+SqTqTnXQ/EpqOqwV5NoUxocrYrQdEtI6FFbxH8ruwke
 N2ZhdXDxAM0ZHfN+MgsovJl9c2YUny6BHeUR6oomyaJYevrZyRfbdMJLWAMSky23ieiG
 tyQqgnPkIP5FNtzS23o1Bxti5n3Xw/vUFh2LsoDNUlGngI+4vNRdRiPgmMGPcwBa2PDX
 iFVaFB1cgq8PnMeAGaZQK/3zJWVOUaaZoeQjgjgqm1BpDKfQMD8AUXDkA13w5kyZs8vs
 5ds8slFkleSlqOF4gpBqE6Z5Fnv5LuLZiQqdh5hjWARDE3Q8XIoWgktKr9/uclCay2v8
 1vIQ==
X-Gm-Message-State: AB4q+uE+EmtSBVTTDW+eluLXg0biqZ7EeuylLqPZPTS+0TW/q7+G8qSd
 vgGiQ1F//zIj6EIlWdXsEqsNsfYB6xRXbLeNg9iaPjqRbtmab2oMICyQ2/0vQsIXwap23oWF3Kg
 79G+D
X-Gm-Gg: AZFdTZdMulkD8rqlAx0l3UQfHW6rk+slf8PHebrTG77v3szHbv/2rZJKfAWcOfdL92/
 X+E/mlF/UgPHhYtRN7/fnmMNN7Gf2Lp7qPEeZ83jSDp+PdxZCCw7rfLAb45vw/6zwqhbPw8H/tW
 l3ogmoIf7LQTyS+s11DaXIIzfIKd8hnHilEnYBvMv0dpRWzmfDigJT08l/aH8T/oU1ElDNxvlmi
 Um2SkdOo/m3X89cywF2WEVMyGry1o134HTZWcoEUmXMjLXb6FzIgOqAPnbSiokcPJD1UoOdrwqg
 yFZntP8YK493RGvFVplbQv3OXzxC7XeYBjaHnuah5iZntsJtxnLfJryGAsC+FaZ272qGzYeO6Cp
 OgVjfK769gGAcjhPd+jw179UvY+QV/vV66EBLtFRiJyeH0wMfUD3KJ8wRWRax8mJewWG4p6WODw
 l9AOOTxLWR6orBk4MXqQBd+GrDAjzyO/A5DLORyKkjB3unP/ZmiQhiR4KT2rPRMs9vEiv791hJA
 50B8/sZGSZ6h9UQh8e+uUDDKzTs/wlzFZjrxUYbQBOnxMNg5iwEI4wWQcZGn1GR82JeOFGI2MqY
 GkOql/Ep2mt1RozCmBNvV2JMgWYo/ZN5ZvaHuWF/3veT5dv/Mjn5E3l5rwCqIBWvcn4F
X-Received: by 2002:a17:90b:4c86:b0:3a0:7261:d58e with SMTP id
 98e67ed59e1d1-3b8ba6d683bmr2958746a91.22.1797013829861; 
 Fri, 11 Dec 2026 10:30:29 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:29 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Junlong Wang <wang.junlong1@zte.com.cn>, Ming Ran <ran.ming@zte.com.cn>
Subject: [PATCH 10/19] net/zxdh: remove redundant flow argument checks
Date: Fri, 11 Dec 2026 10:28:38 -0800
Message-ID: <20261211183019.955767-11-stephen@networkplumber.org>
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


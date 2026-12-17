Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213E6606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XnFDonw1
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1E43540BA0;
	Thu, 17 Dec 2026 21:29:12 +0100 (CET)
Received: from mail-pf1-x431.google.com (mail-pf1-x431.google.com
 [IPv6:2607:f8b0:4864:20::431])
 by mails.dpdk.org (Postfix) with ESMTPS id 16BAF40A4B
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:29:05 +0100 (CET)
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8c4cc85a315so803913b3a.0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539343;
 x=1798144143; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1iiotA/0xvuhenkZtk+2Bz4rcfnvlKDEqd+iQ09hx4Y=;
 b=XnFDonw1RV1Q8+F7UNl4/q2PTX4dAcRWt3KhOdZTLw7F/9t/dV5NNh7IRwV/RQ3Y+U
 j+TQzG4cGGLgnmsKXGsSSMMYRx+smlGtwzCHYtueSyH2OQjsi+C+NlJo0kQ49IsqMoJX
 4GHJhlCgKLFevJX2OyBm5cI+xNRKpD9GXzFRNn4jBLQqL+mata/208zurImnynHICuxr
 azJEnb26p8NSaxfWARn0Oa/l4FknFlxNmZl4va+UHbJuehbXCHbZ50ApyNOW3ErrBs4e
 ufUQz/Ymge+kV8G10zlYUCv31JfU7IzKkPBOfLzuK3OJROH4KMrZ61z+3lj7UtA9cfAw
 +uuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539343; x=1798144143;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1iiotA/0xvuhenkZtk+2Bz4rcfnvlKDEqd+iQ09hx4Y=;
 b=i3pZTUk0PBkNShdCQo7bMV6+Drvw6qyBLK2QYWBkQ1ukK7fkLgtHN8aZqX2NcBPMO0
 glI9YZS25KkYg+Hic3YiomIcCSvjqDSYYwLfb4g11Mu1FQ10j98dJYoaBSmX9xxsqcIJ
 1u7jrzLwHnTxQeWFaeYidtwwdKOCdRzgBEwvulOZC3nERRnNQmFviFGIj4r4kfOKwVYB
 rFcpZzGGqGETRxuH/3NwOwlpZ+wZ7oSRFZUctS6Jk2nFXWc/mCgJ80ytYlRiOh5pAFOA
 uoMCBNPVc6wAGs5XC9KJ7ket+62OX8gtXaOkF7x/mlShfA3fqbH+/UmrzD+T+SFzkCfC
 wN9A==
X-Gm-Message-State: AB4q+uE96tzI/LAfnJ0KxyJea5bB1PNGDt2odY0kEUKqB9fAxr5xPgM6
 vjKq3n3c0ZJFQwNYEw3b+yX1raYInH7QlWspIikvN4zqPvkFDQ3hIB7bkqEmKMGortATtRaWtBW
 K0infmVs=
X-Gm-Gg: AZFdTZdLN8vYFLAxkbsS+iHp7F9F+hC+S1Xj2PjmHq1WGINC/7fKM8/mooqY09aw+jC
 qIlVIUw3jfYEWunYvCI4zs7/k5GkcTd5OCvjuTbkvup8MKvCqZOwW+yL2ikrf/MSFm42W7chCHl
 8t9UvhHsyeObllyapg9b5LHjg4QwrZRiUVkhrqx/8x6YqZFpJ5/JFCFOsq/I1G/P5Rw2cJVtr/g
 HOGiXB9PilFzM0sYkYVoLAyyKv8GLP6EuT1HYwCJ5U+9EBlcNyR9o41WNaBqb0IJ7VWofBBR0ul
 bHby//5ZsVdu8LE4D2PUrurksJc42/Veh8Vxmib6W+8aBdl0ucBQxdv95XbrdtK5q4fj4UKRr7h
 nIlw/o9lsObvszcycYYKQJGr/zxDL2XHaQyIL20ZO3eFZ8K8LG+uJ+L9sbOYfblNtle2yHhJceR
 XZmfjGiBNBaZxDZdl5Ayh9DocTfFx6E9SEFNqzAPevYeDnghJbJ6KkxuNXspxxYvkYAGKWMPVZD
 2ZGz01qE9pGk+owzWfLkiZNvyMPLx2u/TwuA/pi6rpYZsSN54Liksu9w73mzx7UX9s9z1pZpZic
 Y8/VFBWf/WbHUcE3vJ+2H3gORO0yWQixvnBX+JpxzhTMCw7YRW7HCn4fvzrUvvuVH7wMxPGK+kB
 XUt2I697FsJYeBWRPkxdxeM4i1lbj8c/lxMk=
X-Received: by 2002:a05:6a00:448d:b0:8ef:7375:b60 with SMTP id
 d2e1a72fcca58-8f21279c2cbmr2249757b3a.23.1797539343576; 
 Thu, 17 Dec 2026 12:29:03 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.29.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:29:03 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Xingui Yang <yangxingui@huawei.com>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH v2 19/22] net/hns3: remove redundant flow argument checks
Date: Thu, 17 Dec 2026 12:27:31 -0800
Message-ID: <20261217202845.1535754-20-stephen@networkplumber.org>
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
 drivers/net/hns3/hns3_flow.c | 26 +-------------------------
 1 file changed, 1 insertion(+), 25 deletions(-)

diff --git a/drivers/net/hns3/hns3_flow.c b/drivers/net/hns3/hns3_flow.c
index f2d1e4ec3a..87138521e3 100644
--- a/drivers/net/hns3/hns3_flow.c
+++ b/drivers/net/hns3/hns3_flow.c
@@ -2223,30 +2223,6 @@ hns3_restore_filter(struct hns3_adapter *hns)
 	return hns3_reconfig_all_rss_filter(hw);
 }
 
-static int
-hns3_flow_args_check(const struct rte_flow_attr *attr,
-		     const struct rte_flow_item pattern[],
-		     const struct rte_flow_action actions[],
-		     struct rte_flow_error *error)
-{
-	if (pattern == NULL)
-		return rte_flow_error_set(error, EINVAL,
-					  RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-					  NULL, "NULL pattern.");
-
-	if (actions == NULL)
-		return rte_flow_error_set(error, EINVAL,
-					  RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-					  NULL, "NULL action.");
-
-	if (attr == NULL)
-		return rte_flow_error_set(error, EINVAL,
-					  RTE_FLOW_ERROR_TYPE_ATTR,
-					  NULL, "NULL attribute.");
-
-	return hns3_check_attr(attr, error);
-}
-
 /*
  * Check if the flow rule is supported by hns3.
  * It only checks the format. Don't guarantee the rule can be programmed into
@@ -2262,7 +2238,7 @@ hns3_flow_validate(struct rte_eth_dev *dev, const struct rte_flow_attr *attr,
 	union hns3_filter_conf *conf;
 	int ret;
 
-	ret = hns3_flow_args_check(attr, pattern, actions, error);
+	ret = hns3_check_attr(attr, error);
 	if (ret)
 		return ret;
 
-- 
2.53.0


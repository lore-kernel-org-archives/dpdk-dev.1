Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AB8606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=miT8iatQ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7ECBC42E4B;
	Fri, 11 Dec 2026 19:30:41 +0100 (CET)
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com
 [209.85.216.41])
 by mails.dpdk.org (Postfix) with ESMTPS id 90AB042E02
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:36 +0100 (CET)
Received: by mail-pj1-f41.google.com with SMTP id
 98e67ed59e1d1-3b520f1604fso651203a91.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013835;
 x=1797618635; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1iiotA/0xvuhenkZtk+2Bz4rcfnvlKDEqd+iQ09hx4Y=;
 b=miT8iatQ1EG6LTiTK5Fj8bQSt7R8h7V0mNqppq9ZQTB6hHb3yGIkbBXvfvd4t60qHN
 vUqPgWqoWAkzozq13rXoaOYEV5MxVX1U4o70RoWeroiZxKl8OTnZ4hTFlO4yjhAWynDa
 RfaYrPkEQEEqkNDWlA4MtOP0LdL2V00/QLBFcYhmpzFJvzpRLWQKDYHrLr+aHDJS9gAE
 UusahGRu4nnozcDcHTdN9iCYImgFXly7cuCh8pKtNHtSrFgPYB+ffrsTda9Ps0Wgisi4
 I9OhBEhzDfiZ9Lq/UQU1DiMChk5vX0b6hWubSEs0xduIWa6bMZNnucGO1l1VPdCaK75u
 fT1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013835; x=1797618635;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1iiotA/0xvuhenkZtk+2Bz4rcfnvlKDEqd+iQ09hx4Y=;
 b=jCht1rNwVDNDu6f0m/YLU+bJk788zMmA0NNxeplL52+Mc8i64MeChTY1GzzDZvR34v
 pdt9KJb+XzbJ4wBIcGvlExBFWG7QQYPdK+61ar5xP1/vVDenumQcFAMEYDllEeFv+1Uu
 v14BXDLfUwzbd8Dffwnht++4IVBNwyoZokqpH2D7nYc+hvOoU1d4puMyQqtv9WcEcA7V
 vO2Lz8z7N9kwaxINS3P5vkZjZC1UxB3Rlm09clkeXqDUlRBoaHa1y4dXQu1URuHwal54
 HQ9Zk8ergq4CmB9NwqImkP/4HLd3qSUxWGAwSDqfO2giZMp6ymPfBc+coQfMUQstAjv/
 AWaQ==
X-Gm-Message-State: AB4q+uFyf9Ruurt+YAvNVhZuNR6Iz1MJFw3maUMVNld0r6HhI50VkkMZ
 3juzxNAvG9Ur+695dngNNKJakWTEaIPhLACsulbtOKsgAM8pBzMXbi7vIO4e1/NNp+YY4GD3kXb
 XR+rgF1c=
X-Gm-Gg: AZFdTZcWbUGAO+gY3lNDzacPjE9CM6kfvGtZ1L7FawEWtL7m6eBjD++1tew7Aq5lpcX
 ZrU4C77jbg3v7tNsF6bimzvuWTjqF5E6X8SNqyPhUkh8Ai/WIr63AUH5m8VD3pDKX1ctD2bUY0z
 7WkzncXhilb3PVw5hmQxnesyo1+y4gl3GAryyGUiAXOdqGPxAUyq5Y7G8pWNmfPi5UYsunD9kJ2
 vPLvdwq2V/c+2FpHKIqvIC69MUNNiNWPgp4qxhT+w6qlzujt+xSGPlrMSX7Wtr2j7APsBsJ+R4r
 jlT4qlgtUPSj6wkEa5gzq6X1Bldy4ltXEHQBb5beqvkJsHOSSyhW1+FvWSWqlu873q7Ov5/CFki
 R2iq4qAf/ti0jLzALs2wyhSmlPO351Kl2U6Mg2o3lJez/RXm2lM45MJVM5lkaMdWv/oMvubdjcR
 dI+KjoBNiTXfmU36E/cRD5BsFpgZvgkwj4quI4Kdo70gM567oFqPPxFRg3utaniZLKLPO50RX+E
 lT12Xx8Q3FmuyQxrRJjxm6nfwIKy7wcibXq565cJMfLU7Z+JhR18H49d+3kS7ak0W8kjx6z/UmB
 HguqXxXZiU7vt/Qy8/S8aUup/BQo+IisaDqN7jDMGnIFuTLO8Vn/7qJt2LKzgQ47r2AhxmQdRFs
 Oqcy2/z98T/y1hg==
X-Received: by 2002:a17:90b:2683:b0:3ac:7842:bd50 with SMTP id
 98e67ed59e1d1-3b8ba6d6881mr2893968a91.15.1797013834898; 
 Fri, 11 Dec 2026 10:30:34 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:34 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Xingui Yang <yangxingui@huawei.com>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH 16/19] net/hns3: remove redundant flow argument checks
Date: Fri, 11 Dec 2026 10:28:44 -0800
Message-ID: <20261211183019.955767-17-stephen@networkplumber.org>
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


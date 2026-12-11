Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9866606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SwUZ1DKy
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4A55B42DC7;
	Fri, 11 Dec 2026 19:30:32 +0100 (CET)
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com
 [209.85.215.170])
 by mails.dpdk.org (Postfix) with ESMTPS id 2C9F04278F
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:29 +0100 (CET)
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-ce12f7fb764so561796a12.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013828;
 x=1797618628; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MIneAJxqU1eYwmHTp+pCuB3iHqTVfKISZu+CDkEtNNM=;
 b=SwUZ1DKy4rBiYZd0bBzpBmDGcu+VQWxeBCImaOIN5nDwgSDOnws1G07COeImV+07B9
 1HddHiQizD9tLQBrny3jjjPVzZpvyWp55cjzUN67/zhsFFbikf958xpLn4h0XvhqcNed
 U8lRCfU8Bl9mgev09dRM+q3OyfJbsGpD9oEO+rxYbLkHJzHOfUJgvhWABMCqtIwobx/Q
 6l0v+YI6tqu7wUhceoQV3P5drEq3Iywqnokb3gc00r+iZPlCo0rMgDapxBjCdGiUH0w+
 IVTMaMbaqiqXSWhMNcE19BpwSMVoDSk12Bex0+jYo7Tl7NRAB6/yxFHqDwR/wFJ0PG+m
 Ep9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013828; x=1797618628;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MIneAJxqU1eYwmHTp+pCuB3iHqTVfKISZu+CDkEtNNM=;
 b=sWIFKOohXp9sfQgIqqUJ3jIjh7S8Q9H167QUfOuPsieGgmjpEfAiyTpM0nMI8Ssfkt
 m1+BrukaMtngE9Dq/mCgJE5B7o9VRspDDkuhvImebqK1s7uXq3v1b2nUqkaC82wPyIl9
 W03KLefMg5wIsXsHPPVPVTSokZibgWdUtEKyifDmh47PcIKUnZGKMKCq7sA7DPijOAMf
 6tb5W9/boQB3YMir8uWQuO42AXeJ56K0YD8QHV7PmAoRRobhZ2FdTBgMQ3fgQKK4rWfG
 u6f3EtOQ49PjcBIkyweid0FGQ/b8LChe6Cx+8fMwuJvWK7e1W4S/OljtdRtfu13Us/sX
 pSVA==
X-Gm-Message-State: AB4q+uF57R16EubOnwRzcEH/z/Kz6N/quhHP3F5HprEYOV5yAaOlbbPo
 ntfmlRS6Nj2wDw95Bfuivl/knW3Se8V2+xZhLsBamaxolm4oQ8G/tRJc0C0YfXlnFP5wjPr0yvD
 2XFzO
X-Gm-Gg: AZFdTZcAHKx1bjL5bLXDBYwgLMHA/fl2+GVAPBOpt+rpcafL4QDFTgKeUKlZ02GcbP9
 gYF4TjyuCBrYDfdiFRHk6gg3UI3AoxMbVSnwS51RDhrIAuBRZKLwBxafetX4JPhPFJqQuLWcC/f
 612osafpbXn7J/iY+nBTgNJHDN5sbxlqLIrtPuZpLZg0ApcKLRPIFcj+fabRLxuTjEWJBbhKMdJ
 EBpofKk9/4ejz0RX62y6JyTsUCmb2M6MFW7MHUCAebqDr58QK0AWI9B1pEs+k4q5si4bsdLMY4d
 V2pz1MjPNXUQ8ANEYequN4iuOZ2HWoAw4MeidJoBMsWgJjZXo6SCte3Np9G8+sDQ8eKJgMj8kch
 9Zg7ghrCz6JtKwuxo00Zp5+24fA1ysiELHa1opBCxofoyAjYrB1H5Eb/Kcy7Lw2Le456Bz4VVEb
 xUBGCrGNjknE8+qxebJvoVoCu6qJ2uFu6Xe1yJNueZHnSk9L7PLkqbYhybaJmuFqYRe0YcsVg6G
 r4e4V08v6QUCzjvkbWDUunYnMzWn6kgCQLYzsFm9ItYVw8HwcuJ6QojIfDNeDa9OgjyZTSevUmv
 rQV0B59kM64Cky07Li66UaZI/Aw8nsQaq9O665ZFQsqvF1n7oYaELF2pncwr6chuMKiw
X-Received: by 2002:a17:90b:5690:b0:3b8:adae:ba7e with SMTP id
 98e67ed59e1d1-3b8ba6d6849mr3212292a91.13.1797013827546; 
 Fri, 11 Dec 2026 10:30:27 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:27 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Joshua Washington <joshwash@google.com>
Subject: [PATCH 07/19] net/gve: remove redundant flow argument checks
Date: Fri, 11 Dec 2026 10:28:35 -0800
Message-ID: <20261211183019.955767-8-stephen@networkplumber.org>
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
 drivers/net/gve/gve_flow_rule.c | 20 --------------------
 1 file changed, 20 deletions(-)

diff --git a/drivers/net/gve/gve_flow_rule.c b/drivers/net/gve/gve_flow_rule.c
index aec039c32b..108ec70daf 100644
--- a/drivers/net/gve/gve_flow_rule.c
+++ b/drivers/net/gve/gve_flow_rule.c
@@ -11,12 +11,6 @@ static int
 gve_validate_flow_attr(const struct rte_flow_attr *attr,
 		       struct rte_flow_error *error)
 {
-	if (attr == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ATTR, NULL,
-				"Invalid flow attribute");
-		return -EINVAL;
-	}
 	if (attr->egress || attr->transfer) {
 		rte_flow_error_set(error, EINVAL,
 				RTE_FLOW_ERROR_TYPE_ATTR, attr,
@@ -167,13 +161,6 @@ gve_validate_and_parse_flow_pattern(const struct rte_flow_item pattern[],
 	enum rte_flow_item_type l3_type = RTE_FLOW_ITEM_TYPE_VOID;
 	enum rte_flow_item_type l4_type = RTE_FLOW_ITEM_TYPE_VOID;
 
-	if (pattern == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ITEM_NUM, NULL,
-				"Invalid flow pattern");
-		return -EINVAL;
-	}
-
 	for (; item->type != RTE_FLOW_ITEM_TYPE_END; item++) {
 		if (item->last) {
 			/* Last and range are not supported as match criteria. */
@@ -336,13 +323,6 @@ gve_validate_and_parse_flow_actions(struct rte_eth_dev *dev,
 	const struct rte_flow_action *action = actions;
 	int num_queue_actions = 0;
 
-	if (actions == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
-				   "Invalid flow actions");
-		return -EINVAL;
-	}
-
 	while (action->type != RTE_FLOW_ACTION_TYPE_END) {
 		switch (action->type) {
 		case RTE_FLOW_ACTION_TYPE_VOID:
-- 
2.53.0


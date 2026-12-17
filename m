Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36EF606A333
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Vsd9sZws
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2AAEA40B9B;
	Thu, 17 Dec 2026 21:29:11 +0100 (CET)
Received: from mail-pf1-x42f.google.com (mail-pf1-x42f.google.com
 [IPv6:2607:f8b0:4864:20::42f])
 by mails.dpdk.org (Postfix) with ESMTPS id 4FBBE406B4
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:29:04 +0100 (CET)
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8f22973cad1so57856b3a.2
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539343;
 x=1798144143; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i/70jLIP1KeX1QOYg62DKjmkjnz23pP9zbr7Han0Udo=;
 b=Vsd9sZwsc5byBW+g4vyk19FXr82BKBrrpOnI5/PStDzDD5MiqyXozX2DbCtd9PNcDK
 rL3KUKYUT/toOviux3kQ2hgwZQaR1Dd/bLy7x09NQGQ8Go5lX/ZK9BDGZamNcbVOrbBm
 9zWDclp+xt90gSpcswKhsIHvyXwAdsmAgA8TOB76iCQU8wt7wGXXN9anzPXR6oVVatcb
 Y39LJ/Ut/UlsOOWTLqtFPRvI6w+BdsBXCRG/jxPEfOPD/sJ3oY/bNz9xDqJRb7GPhWyN
 Fm/NXUNnzAx1O1X8SWGPWo59NZfQz3zU1vEf0Yp4VCp+OLNJcT2BQ6AdGTrFXXSH1vq1
 b8zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539343; x=1798144143;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=i/70jLIP1KeX1QOYg62DKjmkjnz23pP9zbr7Han0Udo=;
 b=o8uYENmszCwi0viYraNsKr0czI9DkVI+6NQXw2rxghX11Z+xVRC5P08DjAiaW9Fgle
 iiw3X3cw9ipbFRbv95BOaZQvTYnMZF4718iMZBnZH3N+KvFKhJ9LFnUypLs5nq61k+hw
 abY056uA4WBSNPWQOBnSy7we/I07Lx50x4djJMporBW1D07QuNtpTeXoxrfxNIb6/0sb
 86HkCJ/SHNmhJ3cHx956NII5fvbt87L/7uNy0n4w8pvaL9h6poBqiuLPHZmU2fAUEfzw
 4TN/URi7Y7XL/wuaYQr83fPYH4XzGP453CjBybN/nQcK3WKjJTejUV+ojxwnxSFwf+VD
 ew6Q==
X-Gm-Message-State: AB4q+uHPYArQn8xhnRcF2wvUNuj4OtMDdLNpQdN/2d8YZqYPs0YdxMcz
 1Hmemih9OnCTDVsNt8UKOnuS0Yix5IeDq6reqcgCKSYyCtYzQh+/AuQH7et9yDLqyoUfPnSCgAZ
 K0D1AkEQ=
X-Gm-Gg: AZFdTZdfI/YmP6Q15bgWba/ls3YXF5r6SHVJ8BQgA3JZbPUz1NoRzMJuqrDEJVslpT2
 zTNXmhhccgPYw7YDvMUnRMzqdRCFzYEChvEK7YryXE8+VvH4tsKs/2H2vp9eYxxK0BHnHeAYqaz
 JEqk/qWx76P+jX3KTwa38mxMqCmOqGo2VUcuIjtHSDffNDT+zcO9cqtVUVrdYkq8Cnr0eNlfSBA
 xxXHwV30TMOHu/XTVJQtxPZqgKlyQDjwXmgKa2LAtc8xDfdYojeIV+ZpWTgM69ihTENq4S/nPFw
 0RYnEW+QAHSpogUaKQmZiz9cYaP1lf6Ft4LGEdiC04ssGGRTEdMwYbs7us44oHt4re0uvH4sBzM
 DW6rJZKJQgfSsZvQVVcWie+BCooLdv52Tz9ZxEH4WPu8eWg2J3EsTleU2r7Pd4yNh7P3yjrRvmV
 l/mpDXW6YB9WvBwJXbwLYXz492k8p0spxoRtyxPynqo8Uc4Ie5WbN7OqBEgj80NymtU+d8sEEXm
 SRL7AvNqmjzKS91VxHx5TOKxNnX2rxPeIdmnIF4GrXOiGnw6U1N2XA6+IBxBV6gnd4AWg+pizX4
 90Wp84i45lCNCQgVqkw2rXtYVINolAfs54BGffSGQs32y5ZRUjQ2vqPz0zJjEndGtThBHo463mv
 Zx1XjWTnGpVpcb8o=
X-Received: by 2002:a17:90b:590d:b0:3b3:b621:4026 with SMTP id
 98e67ed59e1d1-3b96f1a3865mr2530923a91.0.1797539342461; 
 Thu, 17 Dec 2026 12:29:02 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.29.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:29:02 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>
Subject: [PATCH v2 18/22] net/sfc: remove redundant flow argument checks
Date: Thu, 17 Dec 2026 12:27:30 -0800
Message-ID: <20261217202845.1535754-19-stephen@networkplumber.org>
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
 drivers/net/sfc/sfc_flow.c        | 20 --------------------
 drivers/net/sfc/sfc_flow_tunnel.c |  7 -------
 drivers/net/sfc/sfc_mae.c         |  6 ------
 3 files changed, 33 deletions(-)

diff --git a/drivers/net/sfc/sfc_flow.c b/drivers/net/sfc/sfc_flow.c
index 1006243539..fb0cc309d4 100644
--- a/drivers/net/sfc/sfc_flow.c
+++ b/drivers/net/sfc/sfc_flow.c
@@ -1238,12 +1238,6 @@ sfc_flow_parse_attr(struct sfc_adapter *sa,
 	struct sfc_flow_spec_mae *spec_mae = &spec->mae;
 	struct sfc_mae *mae = &sa->mae;
 
-	if (attr == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR, NULL,
-				   "NULL attribute");
-		return -rte_errno;
-	}
 	if (attr->group != 0) {
 		rte_flow_error_set(error, ENOTSUP,
 				   RTE_FLOW_ERROR_TYPE_ATTR_GROUP, attr,
@@ -1322,13 +1316,6 @@ sfc_flow_parse_pattern(struct sfc_adapter *sa,
 	boolean_t is_ifrm = B_FALSE;
 	const struct sfc_flow_item *item;
 
-	if (pattern == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ITEM_NUM, NULL,
-				   "NULL pattern");
-		return -rte_errno;
-	}
-
 	for (; pattern->type != RTE_FLOW_ITEM_TYPE_END; pattern++) {
 		item = sfc_flow_get_item(flow_items, nb_flow_items,
 					 pattern->type);
@@ -1616,13 +1603,6 @@ sfc_flow_parse_actions(struct sfc_adapter *sa,
 	const uint32_t mark_actions_mask = (1UL << RTE_FLOW_ACTION_TYPE_MARK) |
 					   (1UL << RTE_FLOW_ACTION_TYPE_FLAG);
 
-	if (actions == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
-				   "NULL actions");
-		return -rte_errno;
-	}
-
 	for (; actions->type != RTE_FLOW_ACTION_TYPE_END; actions++) {
 		switch (actions->type) {
 		case RTE_FLOW_ACTION_TYPE_VOID:
diff --git a/drivers/net/sfc/sfc_flow_tunnel.c b/drivers/net/sfc/sfc_flow_tunnel.c
index 889fee569a..9bf4056ee2 100644
--- a/drivers/net/sfc/sfc_flow_tunnel.c
+++ b/drivers/net/sfc/sfc_flow_tunnel.c
@@ -71,13 +71,6 @@ sfc_ft_tunnel_rule_detect(struct sfc_adapter *sa,
 		return 0;
 	}
 
-	if (actions == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
-				   "NULL actions");
-		return -rte_errno;
-	}
-
 	for (; actions->type != RTE_FLOW_ACTION_TYPE_END; ++actions) {
 		if (actions->type == RTE_FLOW_ACTION_TYPE_VOID)
 			continue;
diff --git a/drivers/net/sfc/sfc_mae.c b/drivers/net/sfc/sfc_mae.c
index b0e8b02b41..8564326216 100644
--- a/drivers/net/sfc/sfc_mae.c
+++ b/drivers/net/sfc/sfc_mae.c
@@ -5215,12 +5215,6 @@ sfc_mae_rule_parse_actions(struct sfc_adapter *sa,
 
 	rte_errno = 0;
 
-	if (actions == NULL) {
-		return rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
-				"NULL actions");
-	}
-
 	/*
 	 * Cleanup after action parsing of the previous flow.
 	 *
-- 
2.53.0


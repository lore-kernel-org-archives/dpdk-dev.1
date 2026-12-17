Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4242D606A329
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TvG+183V
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 04664406B7;
	Thu, 17 Dec 2026 21:29:03 +0100 (CET)
Received: from mail-pj1-x102e.google.com (mail-pj1-x102e.google.com
 [IPv6:2607:f8b0:4864:20::102e])
 by mails.dpdk.org (Postfix) with ESMTPS id C635F40697
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:28:58 +0100 (CET)
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b8b7bc139fso543327a91.0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539337;
 x=1798144137; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ItzFFZrU9s4H6HX74PZF4OUgFeQmz+gPKkXRbSnyqeg=;
 b=TvG+183V2CiqRrwpS1Ym2hpWmOZjbYrBbDPjwlTaELtYK3GasHWR1TYXSls7E7U38f
 sRiNR7/IyYEXqZxkHxaTRL+/NPJIpiYNBA97qpW6TRjHZe35fTuhM/Bg0kGT2xajpFNI
 BAOv7OqtCAeMs8lHISzk4RTTbzzSN09nvDnuMOQfjA6MTU3iBijypBalG/m52Ziauors
 kytgn14DUNvDWFFlHQpx5xftjZIZH89C43P+wZ6OcxrndU/EvSaN+Hfq6WMfBs3d1bBz
 9Ru45sd8F+OIGLAof1chH2C1JeHWS9d6DwALG9GcJVBVa7HTqyUjcZTbwLuZanfvUxeQ
 b9OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539337; x=1798144137;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ItzFFZrU9s4H6HX74PZF4OUgFeQmz+gPKkXRbSnyqeg=;
 b=Cd1uzLR6ZE7dBYiNhAc+k8AbVgdgkklxHPCR2kDP8rWbi/rZKR3bXn/hzrsAkPwc8w
 rjsf8SI6f+u1BPjTucKAh0jTxbmRi4Gbe4pbDTnHD+YMQ/Nll3SPceA4j0voG+VnLpwc
 F17t+gR1xL2rpc7hahASUN5A0oRJkFcADscHZcLn8vkpm6EOq8Qga1dA+7vIOAaZUng/
 pr+kshzZU42kR3uMWVvKVydkfi5FDWd82ti+WfQFJKrbM/cCaoFSUrnXHlwHJE+tbQi3
 F/z7eyabIJq6bMILIFHtIgG/wGzO7Z9xcUqNQpBhC1s+5Wf9HvJZSeTmhyA1qQQRZxwe
 1QyA==
X-Gm-Message-State: AB4q+uGwVLVQhH+vkrjgxSRLwyztxerDXRM/8P7q3/ub463eZCQFeeiQ
 /mHFmXtRYlJAQpAchEdOYq4NzhiZn5bKOY4frZymee5tFO0w5j2GxqYV4ZPexyS88+G6voZzB2E
 JFx51
X-Gm-Gg: AZFdTZdpjvciEPFberj6v7Ux8g76i74/EELnqN4ONNgl4SM1lN0ne0y94qPFGxKVe/4
 Gq2Ewjk5vyPr5yDhF4fXt8u+tcboM+Gu6LYAjVvI4F+osQow6IgvUqRjWquTsK3ZO55Tku+ZlWw
 /lWaNvpUo4mIp131ioyTljcT0UQDyS1FVRvgFlaySmSFBbJrO4xkx6jfpopb+wGU9S0COGtlUps
 FrPiAF9FpY6j7fLrZXfg5xohZP9iF59yyauWk9wnqEy0FYQeNVN8+7tErmWrVeYEVXq3/JL1LUi
 HHjQtU7Rl84NbMawhbQxoiC94+Vthf1OgXW3/XGmnwBFo94IeBWvG3UsbYQ61NMRiU/ohvR+wMi
 OM+77oTkoab3KRvK4GnMVXFhh8BWKxGn5Etq4MlysobqiDNLiFJYGBzDcrDkD/suko0c5txdk7E
 1JQzeQOIhlFsl1j4TXWtoFA/pDaLJphKFVA4ZPSDgvRsHhNg3RvNWxZC7Y4VEWtgoBtv6fum8GY
 9BCqn4GOg4OlPjiTFBmHhj6RENDm10s0LWy3qwMSrkaDTXSX6MeJTURRhBJd8IY69Zxz+xSLrH3
 tfQGbDoSunu39YGC3XGNKKpiHG4Hn5QtLXE/fBSv5E2fYDy/Vtc2RVke1HbPtjUBVe2KCt4Veex
 xJLv2NsjT3xtFr/8=
X-Received: by 2002:a17:90b:39c5:b0:3b4:ab19:ae09 with SMTP id
 98e67ed59e1d1-3b9702df593mr2021167a91.52.1797539337129; 
 Thu, 17 Dec 2026 12:28:57 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.28.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:28:56 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang <zaiyuwang@trustnetic.com>
Subject: [PATCH v2 11/22] net/txgbe: remove redundant flow argument checks
Date: Thu, 17 Dec 2026 12:27:23 -0800
Message-ID: <20261217202845.1535754-12-stephen@networkplumber.org>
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
 drivers/net/txgbe/txgbe_flow.c | 126 ---------------------------------
 1 file changed, 126 deletions(-)

diff --git a/drivers/net/txgbe/txgbe_flow.c b/drivers/net/txgbe/txgbe_flow.c
index 39d94eb1ea..aeb2feace0 100644
--- a/drivers/net/txgbe/txgbe_flow.c
+++ b/drivers/net/txgbe/txgbe_flow.c
@@ -113,26 +113,6 @@ cons_parse_ntuple_filter(const struct rte_flow_attr *attr,
 	struct rte_flow_item_eth eth_null;
 	struct rte_flow_item_vlan vlan_null;
 
-	if (!pattern) {
-		rte_flow_error_set(error,
-			EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-			NULL, "NULL pattern.");
-		return -rte_errno;
-	}
-
-	if (!actions) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				   NULL, "NULL action.");
-		return -rte_errno;
-	}
-	if (!attr) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL, "NULL attribute.");
-		return -rte_errno;
-	}
-
 	memset(&eth_null, 0, sizeof(struct rte_flow_item_eth));
 	memset(&vlan_null, 0, sizeof(struct rte_flow_item_vlan));
 
@@ -613,27 +593,6 @@ cons_parse_ethertype_filter(const struct rte_flow_attr *attr,
 	const struct rte_flow_item_eth *eth_mask;
 	const struct rte_flow_action_queue *act_q;
 
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				NULL, "NULL pattern.");
-		return -rte_errno;
-	}
-
-	if (!actions) {
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				NULL, "NULL action.");
-		return -rte_errno;
-	}
-
-	if (!attr) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL, "NULL attribute.");
-		return -rte_errno;
-	}
-
 	item = next_no_void_pattern(pattern, NULL);
 	/* The first non-void item should be MAC. */
 	if (item->type != RTE_FLOW_ITEM_TYPE_ETH) {
@@ -865,28 +824,6 @@ cons_parse_syn_filter(const struct rte_flow_attr *attr,
 	const struct rte_flow_item_tcp *tcp_mask;
 	const struct rte_flow_action_queue *act_q;
 
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				NULL, "NULL pattern.");
-		return -rte_errno;
-	}
-
-	if (!actions) {
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				NULL, "NULL action.");
-		return -rte_errno;
-	}
-
-	if (!attr) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL, "NULL attribute.");
-		return -rte_errno;
-	}
-
-
 	/* the first not void item should be MAC or IPv4 or IPv6 or TCP */
 	item = next_no_void_pattern(pattern, NULL);
 	if (item->type != RTE_FLOW_ITEM_TYPE_ETH &&
@@ -1128,27 +1065,6 @@ cons_parse_l2_tn_filter(struct rte_eth_dev *dev,
 	const struct rte_flow_action_vf *act_vf;
 	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
 
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL,
-			RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-			NULL, "NULL pattern.");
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
-
 	/* The first not void item should be e-tag. */
 	item = next_no_void_pattern(pattern, NULL);
 	if (item->type != RTE_FLOW_ITEM_TYPE_E_TAG) {
@@ -1551,27 +1467,6 @@ txgbe_parse_fdir_filter_normal(struct rte_eth_dev *dev __rte_unused,
 	const struct rte_flow_item_raw *raw_spec;
 	uint8_t j;
 
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL,
-			RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-			NULL, "NULL pattern.");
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
-
 	/**
 	 * Some fields may not be provided. Set spec to 0 and mask to default
 	 * value. So, we need not do anything for the not provided fields later.
@@ -2186,27 +2081,6 @@ txgbe_parse_fdir_filter_tunnel(const struct rte_flow_attr *attr,
 	u8 ptid = 0;
 	uint32_t j;
 
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL,
-			RTE_FLOW_ERROR_TYPE_ITEM_NUM,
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
-
 	/**
 	 * Some fields may not be provided. Set spec to 0 and mask to default
 	 * value. So, we need not do anything for the not provided fields later.
-- 
2.53.0


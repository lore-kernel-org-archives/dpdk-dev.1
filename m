Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B67606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IALswYvo
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 452C940DD1;
	Thu, 17 Dec 2026 21:29:14 +0100 (CET)
Received: from mail-pf1-x432.google.com (mail-pf1-x432.google.com
 [IPv6:2607:f8b0:4864:20::432])
 by mails.dpdk.org (Postfix) with ESMTPS id DB8AB40A82
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:29:05 +0100 (CET)
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8e1cd45e26dso843399b3a.0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539344;
 x=1798144144; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zxgld21EEmmpn71kw55EKwPVdqTWt+VJYvsSm5Yeu08=;
 b=IALswYvojNIv9iu/QXeamhKy1SYrxKaTarN3FyJ1Etf1tr/h7E0ZunyIbl9HAS1x/t
 s0N+3YTmHTId3ovwAuJbpL0KiSP2K+vyVf7vxP2uDR7IESuayM811ICYxp2oqudj78Kh
 Ro0pToKjjBa+YeisjHbQzV5aniJB0EF9dhPiCsk7AZdLW39dEJ3bRDVL1ANdzMzz1Lu1
 aF0SBpS3atSJ2XsDJwP76ZrtfBn/tTq8DGasBPdarFQHp6UynLXFjt2xU2Hf0XM2u+sI
 UdPR3c/nK4aCYiSnG2hcWNFj9eq5HGrlXcI6/wC21+6lcoivB8BMlIdNsDXZluuxY9No
 1M5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539344; x=1798144144;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Zxgld21EEmmpn71kw55EKwPVdqTWt+VJYvsSm5Yeu08=;
 b=DcwD+ymDHISbiL2KpY1t5x6KcVWKPRcm7HFXw7p9z+ZHxtZXRV8g+6nnCzAUp8x6v0
 jeZfq6fsyJAKZ2A+2BoXBUBYftjghj0sFwrHhS3nPaI4b7jCDWX0Ez++CPV6FncNARnL
 soGjf7GQfUy7M+d3Sw6p5BeLFMoHNpyGgXeNYzBOsXFKGdRzFnbx0YMhKbS6Y2iVE5+L
 SQ8MsV2p6FHrF7OwprxwSHQz7vTxc3a5a1oWzsR7ST8nPV8zubFfZJcqO6U9f7wlFVIh
 lWZLUyIuI4Qv/XSfae80p8G2Gdy3MrGWdUtFJC5B4RZLKJ0fAXYgvfXAYXH0MaAx6JI6
 yDEg==
X-Gm-Message-State: AB4q+uGJ0TbB/FPO8tHJszMfMIYCejP7VzrwAs2grT0njzIPq/KwXh1I
 tFOMi24Xl8DDDRD9x22GyIpehXWWpk3td5+9DV1m7fyGsFI3PG5lsQd45q3HYM8VspRb50ifY37
 RKMz0nlE=
X-Gm-Gg: AZFdTZdzdjcyxPuvw2u7m2vr1mW4jjVCfz/ahY5EFhGGH1uFnq+emTtJna6dq/1kxyV
 CVuk6V0IMToDTC8Pa5nrhuy/Si+IPQddJK4cPmQvoN1XCLB7ZQjEHkQ4WMlCtm3SZMCZFF6YFN5
 MfITAlMY4NEFmfTI8uFAcT9y23J1kPkqi7QCSRoug683huFh3cd1BzXEuV+SebbF4hKQ7cwKK9R
 FVN4z3MF0kIK842veji12Jr4rs+qmKjprzBgjp8JmGtI5bnty1t8XHCU7dLsaDcIMVekyiGoChq
 nbvC7tGXyjT8rIAWWImdQSFeh0/Oi8ngGrsEEvxcftBOrevGtOoMXj0deJamZu2jC3xwNxsg7tk
 xGOpwLsbryuUbenumkmnbiFOPxJbeVXJxCBkMGQjs0OTZqhYrrX5DPsPBSI/Qz0ASjL0z15jfjM
 siFnHU1+cbWYlNNgKUmmDCF/NV/bTRmn+yJUEOEsneuSa7XzNa+LMJeYL4FPyAm4LK4dW7VMvMg
 oxFHCXKZTyNC4rdZzpbCDwDls4euZ7N4m6Ij4V45K9HMkzvDh96PCSfu9j83Y/4hu0o52qfu3MT
 wQ0G9tY5zQUnTJyA+kY5NAHUS3JUIEOQofEgmGrw5xWIy0YNSThZMlyGbbQIGuGMTIkGLCcizum
 04QoyPF/rZdDKIg==
X-Received: by 2002:a17:90b:1c81:b0:3b5:9a2:c8ab with SMTP id
 98e67ed59e1d1-3b97002e4a9mr2377386a91.67.1797539344325; 
 Thu, 17 Dec 2026 12:29:04 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.29.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:29:04 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Rosen Xu <rosen.xu@altera.com>
Subject: [PATCH v2 20/22] net/ipn3ke: remove redundant flow argument checks
Date: Thu, 17 Dec 2026 12:27:32 -0800
Message-ID: <20261217202845.1535754-21-stephen@networkplumber.org>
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
 drivers/net/intel/ipn3ke/ipn3ke_flow.c | 27 --------------------------
 1 file changed, 27 deletions(-)

diff --git a/drivers/net/intel/ipn3ke/ipn3ke_flow.c b/drivers/net/intel/ipn3ke/ipn3ke_flow.c
index 941d2921fb..5247528a4c 100644
--- a/drivers/net/intel/ipn3ke/ipn3ke_flow.c
+++ b/drivers/net/intel/ipn3ke/ipn3ke_flow.c
@@ -669,15 +669,6 @@ static int
 ipn3ke_flow_convert_attributes(const struct rte_flow_attr *attr,
 				struct rte_flow_error *error)
 {
-	if (!attr) {
-		rte_flow_error_set(error,
-				EINVAL,
-				RTE_FLOW_ERROR_TYPE_ATTR,
-				NULL,
-				"NULL attribute.");
-		return -rte_errno;
-	}
-
 	if (attr->group) {
 		rte_flow_error_set(error,
 				ENOTSUP,
@@ -723,15 +714,6 @@ ipn3ke_flow_convert_actions(const struct rte_flow_action actions[],
 {
 	const struct rte_flow_action_mark *mark = NULL;
 
-	if (!actions) {
-		rte_flow_error_set(error,
-				EINVAL,
-				RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				NULL,
-				"NULL action.");
-		return -rte_errno;
-	}
-
 	for (; actions->type != RTE_FLOW_ACTION_TYPE_END; ++actions) {
 		switch (actions->type) {
 		case RTE_FLOW_ACTION_TYPE_VOID:
@@ -836,15 +818,6 @@ ipn3ke_flow_convert_items(const struct rte_flow_item items[],
 	pattern_filter_t filter = NULL;
 	uint32_t idx;
 
-	if (!items) {
-		rte_flow_error_set(error,
-				EINVAL,
-				RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				NULL,
-				"NULL pattern.");
-		return -rte_errno;
-	}
-
 	filter = ipn3ke_find_filter_func(items, &idx);
 
 	if (!filter) {
-- 
2.53.0


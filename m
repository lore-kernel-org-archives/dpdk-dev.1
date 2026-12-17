Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7382606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hCcFwTjJ
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 3E20A406AD;
	Thu, 17 Dec 2026 21:29:02 +0100 (CET)
Received: from mail-pf1-x435.google.com (mail-pf1-x435.google.com
 [IPv6:2607:f8b0:4864:20::435])
 by mails.dpdk.org (Postfix) with ESMTPS id 46F3440697
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:28:58 +0100 (CET)
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8e23e2f6fb2so522470b3a.1
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539337;
 x=1798144137; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MIneAJxqU1eYwmHTp+pCuB3iHqTVfKISZu+CDkEtNNM=;
 b=hCcFwTjJrJPZobZUUp1fK0qcQWxKYRcYrM1FDvmvz47uyrQgonoKXR1Hoq0/MhyFFG
 8V+w5IBrSCUZThdygxdITparREwSEHbLGXdS6b3Z/5NNZDTz31rKiHp3k0gtlZUsf89d
 bOENjAuYlMYVhB5cudBG+tMQK5pyOwlRRvwPpPb1iLnU6vE1TrbLrN4epBqQsBIGpuUl
 f2vmP+H7bIC6dZAUylHbNI4u2wbZsM3fvby1X/zWJf/UKMAwJz0f9gA9ISMA6crg2uSA
 1jpitrmKJB1ZFio7Xf71PC/MAA1ibxkWzvGI+WPTuGJ4rmcBE33ZvBfQlp2X5uvcJ7QP
 ibrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539337; x=1798144137;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MIneAJxqU1eYwmHTp+pCuB3iHqTVfKISZu+CDkEtNNM=;
 b=PTzGW19LJD4SPJnbkBT4wTj1jNwJ8J5S8dMK2zXtQVigpCQYECTVPWpKNe7pGJPPEO
 MWM5QXEGExO8PHbKzyoXJQ0J4pq0TXDr7MtucB49q6ZVbAe2RzpJ+My+soZvEOP7Db5g
 tgr3mXeFl5G29pGRWxyEgt1RYFSns86T2M2zW54Ew7Sf7+jpASQvXodWc71EsrLPLxMQ
 3bBIhlXN35LG4AGLFUMykdf6SHX3ungPr95dd6gZ1LJQIuBPMAOST325kqRh31dQfUe3
 5e5iiz5R8FO2PfyOLEltiw3CaYqWaQORaxm6jroPBwT9NWfaU7Ol+Jw8d0N1uAEUJl28
 soJw==
X-Gm-Message-State: AB4q+uHXAm2Cvw1kdP4ATCbzPo6FMlrM8cBwImIPyHTYkkSr1dbtHD++
 T872LohLjwyShtjvO9xQCjnJiHaRwtlCaCi7LvYvx0ASZoRZqfq0Dz9lruwqetsIr3njhbNC6WF
 ymHhpP6Q=
X-Gm-Gg: AZFdTZcOfWv70ywwR2Hc7780nCESe3PM/E6jv0/AYQ75N0FMWECnLNnAh5BUIWv6t7Z
 L8ehKlWVBMAcx5OBZg/pri0UaB+YE6vfeN4aKszVAR9PS8iwCwhFtdleVpcVjVEPhv4GeIpVD2D
 tFuG/HhDULF1069AVpmNd5ybL2d8ZWbz5fEmmN+ZSt2MYn1lgxhRPvKxVq7QwgOHlh90dMyzlH+
 dQlo9eJ/1fF6Oloee2wrw0O8F50K3G8o0+WPl91vU93L+GJ9FWEdGehUknCXHbcZ+QhhWjjttrO
 /UnTgbfMQyTsdl7PbSANjFpdmDxAz3FJeMJDeJMhtavGHyVVePhnjUnbSZRGffMPEZNKnJvpPzR
 8BlyN5KQreclcB8SxVg40j9+/bZ6Ii/qHzknlPbFXjpyh6tN1R/8pHdZlKC12iNKS2BhluLjZT0
 psfooLxOLp56aOK1pUX/4lsYOhz89/MLXQ4SaWRNlv/5wdWDYPx6cXeu/Qs+A9rxDIIP+0JKgf+
 jBe1zMOe+hKFSKONDH7OCoaYdFVYbcfaobSnjmhVPsitHSi2rxTA2URvt5K094jX8dHEKSWRIe7
 xFwPh5bTAXU+6Qd+/9djb/IvZP9w8tiRtcdoGvG9wZf3jZro3Y9uY/B3dkmk3IHZ25on0n0zFBm
 IxyS4ryC+LArv2Q==
X-Received: by 2002:a05:6a00:c484:b0:8f2:29ca:aba with SMTP id
 d2e1a72fcca58-8f229ca0c3emr87546b3a.23.1797539336321; 
 Thu, 17 Dec 2026 12:28:56 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.28.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:28:56 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Joshua Washington <joshwash@google.com>
Subject: [PATCH v2 10/22] net/gve: remove redundant flow argument checks
Date: Thu, 17 Dec 2026 12:27:22 -0800
Message-ID: <20261217202845.1535754-11-stephen@networkplumber.org>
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


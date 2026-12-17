Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7DC606A329
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T2OCx5Ab
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 70A7E40638;
	Thu, 17 Dec 2026 21:29:08 +0100 (CET)
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com
 [IPv6:2607:f8b0:4864:20::436])
 by mails.dpdk.org (Postfix) with ESMTPS id CD37D406A5
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:29:01 +0100 (CET)
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so785987b3a.3
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539340;
 x=1798144140; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O96tgR7Tciy9elBMRqz6JrXXB38Q3zrracpyco6WV44=;
 b=T2OCx5AbsV7m+WOw4DHv2GkxmidxQFaK2dnURS/tx1LL3ieNBZQYhCgzjtK66qx2Ii
 o65jauU3eTLWTYeAN3UL4kDHUGGn7eEI3usZUqP7x+eWY9WjUY4WIhWjv/umK8s3jNOK
 Xgq93+uDMWzvdDyWVVyZGEKAYi248sZTqAmw/HvPMISB+J6DibCS9epBkdXI7hnQ/7Cp
 MZfmm7JyHU+ekHRiq6UIYbJyJD5jPT7y3dX2wqhmLwrKFPPzzbeaI2k88znkrjgI9Xz1
 cyuqREghabKGcxNjPClDSAyUe1ALwR8rZGL4by3A7pEqrBcHmN7jw52sL8u7PKCeaNRa
 KRPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539340; x=1798144140;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=O96tgR7Tciy9elBMRqz6JrXXB38Q3zrracpyco6WV44=;
 b=Nl7ZQ+JO56ELv6xSxkjMZUQDroYcSjmwJVisjd3S1KONGK02iatUKGEuSY7k8bf/rA
 TfWTJ+9CeJDMFHbHp6n6qw3lYc4BlVIlYyY9NvxaRVI9WuL8mbGXFnjypoxguIdOIYUo
 rd+QD40fuS2Jph6o4PuGBjPUZ4q65y0YdXzDYnk793hWDNxT479EABRodCb0z1AZu+3s
 2QW0BPKCjeqTB7BYhyXJwAerRBXCEZL1dlOQo1sz9yeMXSNKqArT/sQZ4Oybnn9cZfxC
 apKpwXnLsMUaQqvy/37cztGktniUA6+UKXQVsrEhn31MQMOCYiyN7qxdDpFMWkPvRRS0
 XKsQ==
X-Gm-Message-State: AB4q+uEM45sKjIrFwYlP3zkupgbTPNae5V9tvkp/ctikR3n1FL2ayR19
 36x/RwvjDHLWAOYW6c3BtcdtHorH9hiqi2/9dK/hDZ+vdSoVKMlRy+e4JaK0fewaFmzRZ2NJj7p
 R/4i1OdA=
X-Gm-Gg: AZFdTZdpRmBPdXvzngk2r6R8ZeR/cyDnsQeXi05LcPEnYI7yCOFOtGuQmpHojNgcMQC
 22yrZvA9OjW+fpox502NTLeSBw9AEz9RZNgi300nYj4ipLxVrVnPiyhg/xyg3FTnBWg7K01n0xs
 B965z6wnmZ+4uXXncKOzxSm7d7P9wyKXnT2y7SoFczbgerRvbGuPfhncDmeBC8imGlnObHhdx7I
 6VKIvrU5UDu1lmzM5Dtb/wbZ2syaRmIsYvfZyGydnOkpz590HEGAOpVK0ljrvJDiCmm54mUlJRC
 wtNDSmz04RnDH7MqnCd5d+dsbacbM5VH+5FZw2hhquW6J18tV+XPaxrGjzEgXxWSAO5ie74Zf85
 95VpoUXGfh9zsxmdNReINvpZm0GV2FlyPH/sJI3hcXhPadKV2/MnYSd+t1AEyIfBXp8fPwZWU9p
 zfAz4IqBxiUBTOcrFvXvJb/gRZ3YweQfp9j63wxOsq7k316eFDo7zskZbcsWgo3ZW3EPtmHmiWb
 fhs2vZxuoJJjloPOBlQk5/nWD3rqw0mjvOxNvCnY1flIH0HmgXNjbd8Y7M5cDswmjRwYp0Sr/M+
 nwyGP8EAOV2EAWkXDb7TMR9Havqu9AkrOMXWbXFKpkLihne6bH0oEGGgvgJupNfuXZOtXFeB/zP
 e86XdH5G9usr8tA==
X-Received: by 2002:a05:6a00:400c:b0:8e3:9554:7012 with SMTP id
 d2e1a72fcca58-8f211be226emr2566298b3a.39.1797539340192; 
 Thu, 17 Dec 2026 12:29:00 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.28.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:28:59 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Devendra Singh Rawat <dsinghrawat@marvell.com>,
 Alok Prasad <palok@marvell.com>
Subject: [PATCH v2 15/22] net/qede: remove redundant flow argument checks
Date: Thu, 17 Dec 2026 12:27:27 -0800
Message-ID: <20261217202845.1535754-16-stephen@networkplumber.org>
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
 drivers/net/qede/qede_filter.c | 21 ---------------------
 1 file changed, 21 deletions(-)

diff --git a/drivers/net/qede/qede_filter.c b/drivers/net/qede/qede_filter.c
index cecb58c997..27eab54f94 100644
--- a/drivers/net/qede/qede_filter.c
+++ b/drivers/net/qede/qede_filter.c
@@ -684,13 +684,6 @@ qede_flow_validate_attr(__rte_unused struct rte_eth_dev *dev,
 			const struct rte_flow_attr *attr,
 			struct rte_flow_error *error)
 {
-	if (attr == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR, NULL,
-				   "NULL attribute");
-		return -rte_errno;
-	}
-
 	if (attr->group != 0) {
 		rte_flow_error_set(error, ENOTSUP,
 				   RTE_FLOW_ERROR_TYPE_ATTR_GROUP, attr,
@@ -737,13 +730,6 @@ qede_flow_parse_pattern(__rte_unused struct rte_eth_dev *dev,
 {
 	bool l3 = false, l4 = false;
 
-	if (pattern == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ITEM_NUM, NULL,
-				   "NULL pattern");
-		return -rte_errno;
-	}
-
 	for (; pattern->type != RTE_FLOW_ITEM_TYPE_END; pattern++) {
 		if (!pattern->spec) {
 			rte_flow_error_set(error, EINVAL,
@@ -864,13 +850,6 @@ qede_flow_parse_actions(struct rte_eth_dev *dev,
 {
 	const struct rte_flow_action_queue *queue;
 
-	if (actions == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
-				   "NULL actions");
-		return -rte_errno;
-	}
-
 	for (; actions->type != RTE_FLOW_ACTION_TYPE_END; actions++) {
 		switch (actions->type) {
 		case RTE_FLOW_ACTION_TYPE_QUEUE:
-- 
2.53.0


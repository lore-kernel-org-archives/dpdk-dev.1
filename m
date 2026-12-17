Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED16606A32C
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SPuxXMmY
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 51DDD40A75;
	Thu, 17 Dec 2026 21:29:09 +0100 (CET)
Received: from mail-pf1-x435.google.com (mail-pf1-x435.google.com
 [IPv6:2607:f8b0:4864:20::435])
 by mails.dpdk.org (Postfix) with ESMTPS id 71633406B0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:29:02 +0100 (CET)
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so598327b3a.3
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539341;
 x=1798144141; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NAVlIORojHbYRtzy3cCwRNa2oaxj3m0OJoVy85T3efI=;
 b=SPuxXMmY3uU7iaSYsp3JXk8a29W3k8HfK/bZ1I78JVon8E2fg2eSsMdR261IhrZ0ek
 qM6nI+PfhKTDPgo76GrT/PTCUobxWrSEfhOQaqGv6rwUBXOQFo5wNIft+q18lqTpVRoO
 i5ugAu5QFxZ24LFscTWALJXfonbYmwe3x4T59HVjQvT6RsVYJzmkCzM+qaskXVzoKdj+
 4iWBg/pp1lZJNITvb705PSekpoqWRif/mXSW/CYnR4SG9au+vOPoYWtVp8p66Z6bR5Rg
 meuamat1o2JJbkDNHrC2qb70c3TNAK81TIRZsiiscXdhdOr0e26OPPGVfcGh3d4LlMZs
 H1NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539341; x=1798144141;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NAVlIORojHbYRtzy3cCwRNa2oaxj3m0OJoVy85T3efI=;
 b=an/XJk2R2mqP+2DNu+OWDj1mQLEA2XIM2Z6DfbGOJOEvdKhOSkSDSefgULtkMUuvzC
 L9JJPNDSemct3m03CPwSyHzZaD6Ru6NqeohQp6YCSpC3jtckyX8LyiEjiOilra2NVMvI
 YTW19nvOYsENbJcvBESSfG+HwE6MfL8G5xlYNjWOkqFgjE77EyhaPeLZbZJjECy71wQo
 H9zk888Huip566kXk0h5cSoCsmO0lX5tJZUS3O/8SEr3suYY2RDF7s0GJaCLMpMYIVC3
 rjAUwdq+PUs4nNFpHs7OfIDY+K1H51HNqof1Ww896ICkflDxAgITmFiK1GTlbgzw5WJp
 8wYQ==
X-Gm-Message-State: AB4q+uGdZ6PIZNW7Q/hnXbN+Vkj+LRFCIOCsCQ7UcOb1fRhpKTTqe0Gl
 jxIqBrz/A0N0eqosl0Hso78OOaotpJjF3gxOTfRQ+hzLyjT+gwVqDup9B4S3Qd7BCJ1ml/FjZZr
 GON5hHdw=
X-Gm-Gg: AZFdTZfK5OnwN9U+c8hpdJoUW77OIQ/L2YgDVPFrFHgKPemmlueZhb+Hw4pQvJ1nmxa
 KrTew57F35LDJbMeke46p8NV/3uKRJoUWkorintU8z0KklbENpTMsfdPu9LG1JEEUJPdM93ODwx
 At6XKXUvPk4DoGNUX9uzHVFyk84jtRo3lxTomLqY1f+8ID0nS/ZirV6557xZbcSMNNkMTAzlZbA
 ZsL8i+fSaKVn7rsDCg4ZccvnXNZ/GiiI8Aub/7SnkVrTcpdmk54ZVyf8c35gBVOscm4skVWw8Fn
 r7MYiohH5Qsvz4RS2eGqpR/1/iEov26ZC9bpEXggAqaQ9rOcx42KICjmPwa8X9IcJPHRg8wylUe
 i/JHmRc3P2jaywyTzt54TlXlci6KEDaRI4tCnvqghegQx5pVZxLf7yA7B1F8FqPy+h6evH/FAUz
 SyPoCtL3powE0HLF29LJbKs43BbKwW5g6YRi/CFNwpFIGaoL8WH10M29QHZc8+Z+wYIp4jrKvH0
 TGc9rXNnW2wcCVfmwEOGC4VQw8V+jOpjqrsZIA2lm8ixrqnGpZ3dGIMiFFZ75kNuFBXjyzqdL95
 WSpnkxRsSVm2KLBOjyC720A1p8vUNHdW0+CcZKoIHrZbmpbDOpsR+sMgsN2HX9Z2xibxMUXKliZ
 hJfnQ11zOSq0vqg==
X-Received: by 2002:a05:6a00:1895:b0:8a0:7dc4:95c0 with SMTP id
 d2e1a72fcca58-8f21062e615mr2454255b3a.15.1797539340923; 
 Thu, 17 Dec 2026 12:29:00 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.29.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:29:00 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jie Liu <liujie5@linkdatatechnology.com>
Subject: [PATCH v2 16/22] net/sxe2: remove redundant flow argument checks
Date: Thu, 17 Dec 2026 12:27:28 -0800
Message-ID: <20261217202845.1535754-17-stephen@networkplumber.org>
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
 drivers/net/sxe2/sxe2_flow.c | 35 -----------------------------------
 1 file changed, 35 deletions(-)

diff --git a/drivers/net/sxe2/sxe2_flow.c b/drivers/net/sxe2/sxe2_flow.c
index 87ebb3ffde..8072494a8a 100644
--- a/drivers/net/sxe2/sxe2_flow.c
+++ b/drivers/net/sxe2/sxe2_flow.c
@@ -13,37 +13,6 @@
 #include "sxe2_flow_public.h"
 #include "sxe2_common_log.h"
 
-static int32_t sxe2_check_para(const struct rte_flow_attr *attr,
-			   const struct rte_flow_item pattern[],
-			   const struct rte_flow_action actions[],
-			   struct rte_flow_error *error)
-{
-	int32_t ret = 0;
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				NULL, "NULL pattern.");
-		ret = -rte_errno;
-		goto l_end;
-	}
-
-	if (!actions) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				NULL, "NULL action.");
-		ret = -rte_errno;
-		goto l_end;
-	}
-
-	if (!attr) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ATTR,
-				NULL, "NULL attribute.");
-		ret = -rte_errno;
-		goto l_end;
-	}
-
-l_end:
-	return ret;
-}
-
 static int32_t sxe2_flow_valid_attr(const struct rte_flow_attr *attr, struct rte_flow_error *error)
 {
 	int32_t ret = 0;
@@ -877,10 +846,6 @@ static int32_t sxe2_flow_validate_with_flow(struct rte_eth_dev *dev,
 	int32_t ret = 0;
 	struct sxe2_flow *flow = NULL;
 
-	ret = sxe2_check_para(attr, pattern, actions, error);
-	if (ret != 0)
-		goto l_end;
-
 	ret = sxe2_flow_valid_attr(attr, error);
 	if (ret != 0)
 		goto l_end;
-- 
2.53.0


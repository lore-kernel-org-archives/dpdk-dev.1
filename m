Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E3D606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aSYwouU3
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A0BCB40641;
	Thu, 17 Dec 2026 21:29:00 +0100 (CET)
Received: from mail-pg1-x533.google.com (mail-pg1-x533.google.com
 [IPv6:2607:f8b0:4864:20::533])
 by mails.dpdk.org (Postfix) with ESMTPS id 65EB640678
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:28:56 +0100 (CET)
Received: by mail-pg1-x533.google.com with SMTP id
 41be03b00d2f7-ce1b9b956ecso637504a12.2
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539335;
 x=1798144135; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OHf6/B4fOnwuBXhHKeT7EHWs4tC+n3auzR2eb9qhj9Y=;
 b=aSYwouU3IjIKYtAgOOB5rt+Gx6ShAoIVjaib9K25dyHsJRFcRVAzl1N6ZrsDMHkDWY
 QnjHdL6RoKsLmnpy02whFLUWgTgdQr5n9KQq0vyIZJpiwkqVkV4WY66HC0KsaWL4FrBj
 5lNml22l6/nrG6uWOD9jUyyS6LHdnCe/FCIElKm1nM/2lSPR6rehJx0ci39Mf0QnOTgK
 0PHRtyqZzxu9tE7+KBc7Sm/E3h1jT6iQpIMr7T1XZLU/nfJo90lkyQnGzermZSWgNOdc
 5zRQ2IU8QqbOVa9TGKfsCNk3JPazQFSfNrTKipe08DvdCazsalHgBseLpOhQ4ELJXyrg
 XFKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539335; x=1798144135;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OHf6/B4fOnwuBXhHKeT7EHWs4tC+n3auzR2eb9qhj9Y=;
 b=Bt3yqavyU274AuHAPvrKxd1Mz+KXBb4vTym2eci13CAWUOKGc7Ix6EY59ZsvoWXO1v
 nddinjM7AYtEIJOW11ZGx78OqwSQWPF1H/KdJh7FeSInO9KTGD54vJP5rh3qz6S8K/UF
 aT2KgUiuNZHd5Afl80DIFCm88iwRML20T6kpcaedcaw0S5HFnaqivOEDMqtfHFePlBIS
 cswWgCN9PL+cst0Yb79ffsjW0LfYSAUVwEiBQ8Wcbf0x53tvaRVopKXwAlxQ9HbEOg4j
 p/TTl0tunRuXRaJBsmzOkjqkZMm1y6cPZSO6mFE50abiwLc/SeVTmO34iJgt9gzmaEGD
 bUxw==
X-Gm-Message-State: AB4q+uFthpfesulHrwhi30XQD7sCaR6sTyQGyD7YEp7kslhfEF5+MC3M
 nsxQzEpRb3Yp1gJReG4WXyIidxkkiDgaQIybGOo9PpnizrgbWqjEDrtOTJdel2Uu7J14y+E3tq2
 LebBE
X-Gm-Gg: AZFdTZedziSWLYEgN+jMYPl6hfhNdlo+NscrC/mvb1CmP4DJ1z8HN70Q4fnW7ddPEXf
 ChWyEwGUQA15LfkVG2IeqYOXdUYj9fsZsH3yAVs9LoMir14vgieWb1Y/gKtuW/yu39AKAo3dMPI
 z/4A5D5zLFNysEe3G2jXeUCTmoBBgcC4CoGlRnTaZLmvjfSxtfeN1YlhxFgbF7J54TwoofiiT81
 tHettAztDch5MHV/IyrCLaSkzbPD3wZic7aAodw8VzKVLOw6VCWbxJzPbrsLN7VGDBU688FgRDS
 EDwej3xAbDIXL/yaeS/j9fO+KRFhb25FhLlyMqMMLcSQ5NVvUiUolbPH91KOWfxWxhj0FUzFjnd
 rpPyyJwTcUJlQNQc08iSYi8WEYcwnkm7Lllpxnu9mNowjLLvqoMohKqt9K83Mrer3Cib7g78Z7+
 YZ+b61KWnwTbEvs8tD7ROemTByYW606wO1kzKtY+ciHcDqjqhtT9yXUF5tWTzEXqWZMYIpxhifK
 rqbdNUOuGFhVpOLHQ5jFdZ1SiGcHc8sk60SS804ylZuIvHM3n0FU4RA6TZa1rhINqLgwL3+Ovtj
 mcuMu4QPXq5kp/ycjhyEZRG/RikkTEy2tiRE6VGyOszUCmm2OadNU9y/E/9JtR6H3GLD+YJvaQz
 EXP2brp8ipV8A/g==
X-Received: by 2002:a17:90b:3b44:b0:3b5:a3:442f with SMTP id
 98e67ed59e1d1-3b97029e933mr2484215a91.41.1797539334811; 
 Thu, 17 Dec 2026 12:28:54 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.28.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:28:54 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Kishore Padmanabha <kishore.padmanabha@broadcom.com>,
 Ajit Khaparde <ajit.khaparde@broadcom.com>
Subject: [PATCH v2 08/22] net/bnxt: remove redundant flow argument checks
Date: Thu, 17 Dec 2026 12:27:20 -0800
Message-ID: <20261217202845.1535754-9-stephen@networkplumber.org>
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
 drivers/net/bnxt/bnxt_flow.c | 47 ------------------------------------
 1 file changed, 47 deletions(-)

diff --git a/drivers/net/bnxt/bnxt_flow.c b/drivers/net/bnxt/bnxt_flow.c
index 66c2a9bbc1..faa4f47812 100644
--- a/drivers/net/bnxt/bnxt_flow.c
+++ b/drivers/net/bnxt/bnxt_flow.c
@@ -22,42 +22,6 @@
 #include "bnxt_vnic.h"
 #include "hsi_struct_def_dpdk.h"
 
-static int
-bnxt_flow_args_validate(const struct rte_flow_attr *attr,
-			const struct rte_flow_item pattern[],
-			const struct rte_flow_action actions[],
-			struct rte_flow_error *error)
-{
-	if (!pattern) {
-		rte_flow_error_set(error,
-				   EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				   NULL,
-				   "NULL pattern.");
-		return -rte_errno;
-	}
-
-	if (!actions) {
-		rte_flow_error_set(error,
-				   EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				   NULL,
-				   "NULL action.");
-		return -rte_errno;
-	}
-
-	if (!attr) {
-		rte_flow_error_set(error,
-				   EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL,
-				   "NULL attribute.");
-		return -rte_errno;
-	}
-
-	return 0;
-}
-
 static const struct rte_flow_item *
 bnxt_flow_non_void_item(const struct rte_flow_item *cur)
 {
@@ -1758,11 +1722,6 @@ bnxt_flow_validate(struct rte_eth_dev *dev,
 	int ret = 0;
 
 	bnxt_acquire_flow_lock(bp);
-	ret = bnxt_flow_args_validate(attr, pattern, actions, error);
-	if (ret != 0) {
-		bnxt_release_flow_lock(bp);
-		return ret;
-	}
 
 	filter = bnxt_get_unused_filter(bp);
 	if (filter == NULL) {
@@ -2037,12 +1996,6 @@ bnxt_flow_create(struct rte_eth_dev *dev,
 	}
 
 	bnxt_acquire_flow_lock(bp);
-	ret = bnxt_flow_args_validate(attr, pattern, actions, error);
-	if (ret != 0) {
-		PMD_DRV_LOG_LINE(ERR, "Not a validate flow.");
-		goto free_flow;
-	}
-
 	filter = bnxt_get_unused_filter(bp);
 	if (filter == NULL) {
 		rte_flow_error_set(error, ENOSPC,
-- 
2.53.0


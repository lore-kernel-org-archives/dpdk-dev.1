Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD6A606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g6Yy5KwS
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0596042D55;
	Fri, 11 Dec 2026 19:30:30 +0100 (CET)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by mails.dpdk.org (Postfix) with ESMTPS id 5A023427E4
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:27 +0100 (CET)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso719943a91.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013826;
 x=1797618626; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OHf6/B4fOnwuBXhHKeT7EHWs4tC+n3auzR2eb9qhj9Y=;
 b=g6Yy5KwSobqmS39d5vy0dPzK5dd0GDNx3MAztk13Kzs3MSUCF6Rr4vTCiyz0/nCut4
 pGofmnC0exZd6Kw9zY0bHLUemupc505BKCohbIXLB876aN6me/Rf+iQ4s3PC7FPLtO/m
 bVLtyybY0Thhf+/ti943tgS7XHa6eWFZdHWNx7AkYmUECpSz1RGCgPF6RQvACuIEkiee
 q6s1/keMwwQXYdtf7jfrIpfjioWPvEOx8EspZ/+9hzUyBXXY1HEDDGRFJg4w0a6Dv/xE
 MatVJdzoktZ8QtZAnGUW+fa0/HrfX2mZNcxP5U58Snu5IQxi2R++WR6x4u2/M6ZrdHut
 PFRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013826; x=1797618626;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OHf6/B4fOnwuBXhHKeT7EHWs4tC+n3auzR2eb9qhj9Y=;
 b=rI9f1TW/uNW7r+SJ+LxzNUN95xZd2F7l29WzVqyS2yT0KUR1ZYZF20bqix4sSXGWlF
 noDNkV9GV2SpTlSbwTMDrAp0lwR0bwFpduDnsTd9txn1k6NGSHzi0hJffXIgw54HEVC8
 vRAJXawF0e9TaJfHRmjHDX9ZyvNYI/IDfN+0JXQD1b1FttFWtR8w0sSQ/ykTDaRbT7Pz
 yDMRGb+hhZ8+IKQe0ne0Wn3sTundEjhv2aqbUJDCk1X50LmGCVQ2+5IOa9duigypaPWo
 9b/WVHoCYMYBxuLOmCsezC/yguoAeooArSFi+knXVqfJl3VZwlywaHe5tVO6BtmLSk2f
 rurg==
X-Gm-Message-State: AB4q+uE/JUjJFuvRVVpiPXmILCakrgk01Pmhkr5vhKY91w6T4A+Dcl6j
 YU/cuCPFxBQjvTk3edT3bASA43W5ZdMgv3IsUHbewQH/zrzx8u8FoQw4E8fQ9R7JZoSS0dCrhFF
 Tn2P0
X-Gm-Gg: AZFdTZe1mhk0I2ZvhXpJYQXXNhPlIJxio2fTmZe/FBQVxs7Qd05fdElgkiT9NDz+osg
 Chzmqe5Piq7pCAVTKrLx4aPEBDnWLb2pA/dvnjHRnrLn+zibXN/BnxpTUSyeuOWWCIasyRRtLlD
 mH69gtEJlqXzh6m+sMprJeSJZQrG74ZFznYM7JvXvHVd1SvKOEbZTJTGzc8yPHArSLSWDfjWlnU
 uyDnM9xlSqSj0b3SqIc9Vsv10L65CiyopZFqKfA7quSyOVGeAIyBfzK1yCNaP0/pKsL2N7TlGwy
 N0A2EvelMTAAyWlYk8b/n2hSQXdebgs4cGF/og04VZAHH9zAEQSp+DRWGdzX6tHCcaigm9k3nz8
 /2r3asGuDSXM58B7iWl9KDqZWMVz4EXphzycn6CXyw1FC83YZroDMSoGabni8mHHLfH9cDKuue5
 AAkcB9MZGHV2yH6a2MRZ6XIMNfkF+wJo0MlrfcFeBL7M1RuNUdhDVdmAhzOKm8FNayS+8PipmSc
 l4GQd+XGeR0QY/WH2MFqUZAg3l09JOYfgx1u08O6YBuy2lQBahkTL07deb4oDKxRsS0weMqjIVo
 uYmfoHbCKJMEcfL50nb5G3pjcYmdQd9QYcbrxF1i6AqcBbHLOnicgrFJFKuyKtYYl+K6
X-Received: by 2002:a17:90b:57eb:b0:3b4:d4a3:3a47 with SMTP id
 98e67ed59e1d1-3b8ba695635mr3201452a91.13.1797013825815; 
 Fri, 11 Dec 2026 10:30:25 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:25 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Kishore Padmanabha <kishore.padmanabha@broadcom.com>,
 Ajit Khaparde <ajit.khaparde@broadcom.com>
Subject: [PATCH 05/19] net/bnxt: remove redundant flow argument checks
Date: Fri, 11 Dec 2026 10:28:33 -0800
Message-ID: <20261211183019.955767-6-stephen@networkplumber.org>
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


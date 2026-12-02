Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18106606A68F
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 18:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Mw6vg4I/
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5667740659;
	Wed,  2 Dec 2026 19:08:27 +0100 (CET)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by mails.dpdk.org (Postfix) with ESMTPS id 7216D402ED
 for <dev@dpdk.org>; Wed,  2 Dec 2026 19:08:25 +0100 (CET)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3b44bdcea8aso76557a91.1
 for <dev@dpdk.org>; Wed, 02 Dec 2026 10:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796234904;
 x=1796839704; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ykO+DvzoUci+U4mYz7iUfTXDAYMPO0cTzIvQjxhwdc0=;
 b=Mw6vg4I/IVmH6T4DKavB98haQKQpFub1BGxg6AhJub3z52GbcU3OAr5Qa5F9WYdz6n
 MjHUcncov0OEz/vMWmWJaqKeFBB+teQ7JS6c1QpknWjiDyeoXAZybdw3AwUpMlQHrTvm
 YrnfgMFIN2Mh886S70AdClk8qn9SegawIXX69sxlapZ1cvi0w/IV99zttsQ6lc8d+vjY
 KRabq/1hMxov1IPB1mKaq6Wb4ICJAVu/hWtFSvd8+7jjm7SGrhuZSuc5T2sqo1VarHD5
 WmBUSgBeRDLjtYAV/KQh1CIu7gW+iFeIg90ecKBtCsoV7a9WfRksMTdqUqyyS3r0nJee
 xB5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796234904; x=1796839704;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ykO+DvzoUci+U4mYz7iUfTXDAYMPO0cTzIvQjxhwdc0=;
 b=BYI9XNtmPpOm7PxHDMEnGbm/rpq8aXCWQ3pp5UlOPyUKyaSXo7IdC6zZ44jTGCNXbR
 9z7orWhYdySgzcKabrh+ej1ycGHh0958Z4u/k3vUcgZALVK9oBSDgeCk474aFbWn86Zz
 OCQZd66bP4BVJkUA9eTcLMGobiud6tHEhVMYb6BtnZyfz0yWVIFIiFl59H2vw3C1RB07
 3JvNvptLlSeruu2HZuKbrN8MgD0+6PsIaMzTMEUbvQnuqcr6w9gsMgDRdSHkIy7PTObl
 7nhknGOOFsh5R02rmFgnzxQ4sul+Z2OyLfACd2pzD9ir/x6aYOMH6q/xzSScn8xH4j+f
 fvTQ==
X-Gm-Message-State: APuU4Z9FKPagknB3wIuIjyhrHAvnQMHxQg8n4OfU/0cli3EyLbqADNTV
 Qf3GK6G+5CuMrG8wq6Y0LBXe+UzgS/q1b2fT1xVkf3P3tP+TvcCFiDg6pDbyskjkzcdsPmSActY
 Kz3lRsAs=
X-Gm-Gg: AZFdTZcynoTilZ5FikGRAQQBXPRoAcPv5qrXR3iZHu7ztG3Zzh3Vy42GlJP7UTxNAgW
 1ThQ5HLVd4EzexWHusRuRJPEL2cej7MsaM3ekVm4ZRTl3pXEkMgRHFkTwYlxaoQ/hpU55P1hOpC
 P74UykyLHx+OGNR9iXLWmNKVABBRm6Weq75JiOxeqqca1Al4z1cHhVmRIWF76wzNVX9/EhxcavQ
 f65f+J3bq5LkjpiO874oE0cnRxGr+xlyZ9Fq6yW3dtE62SMPVf2PoZC7QQNwSVfVqlzaudxc9ih
 kRjzEvdOzrWwEzv83UDblEyExFwNu8Yqx0ydeGTAaFN5DGzQLX4AJ98BCNy8tXUX9tSLbGe6Mb9
 cWq5X2FHauXqYU/m3CtVxP9DmLGAipwDXpxjru1LpmvXEFLa7uYKuH8GwAzji1MaKiFYDWzELvC
 e2YlgIbQpMvtrQ/HkSvDrldqiIGhABiTYvEJiidEj9sCmf5N74PCX8x9R4zudHq4S3lXXY9HMu8
 OeRbxnyd7qOq8+dKFZtB1IOVIhrPUwiWR1hvOJxneaAPTaPrNS6QRI6+Bwi7HwCEOSq4C8xCQNE
 ay2VgCeL8BLhvVqR88TDcvsCwEMTDyVZ14aqDtZVy/SLyUSryWZ2QiSGwD9QzJPTgbNI
X-Received: by 2002:a17:90b:5546:b0:3b0:a1c6:95ae with SMTP id
 98e67ed59e1d1-3b41c941f9amr26331204a91.31.1796234903961; 
 Wed, 02 Dec 2026 10:08:23 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d65000sm214204a91.11.2026.12.02.10.08.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 10:08:23 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Reshma Pattan <reshma.pattan@intel.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>
Subject: [PATCH v4 2/8] pdump: fix error code when adding callback fails
Date: Wed,  2 Dec 2026 10:07:35 -0800
Message-ID: <20261202180820.4107462-3-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202180820.4107462-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261202180820.4107462-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The register functions returned positive rte_errno on failure.
The caller only checks for negative values, so a failed Rx enable
fell through to Tx, and the positive value sent back to the client
was negated into rte_errno, giving messages like "Unknown error -22".

Fixes: 278f945402c5 ("pdump: add new library for packet capture")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/pdump/rte_pdump.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/pdump/rte_pdump.c b/lib/pdump/rte_pdump.c
index 3d494592b3..56a12f96ca 100644
--- a/lib/pdump/rte_pdump.c
+++ b/lib/pdump/rte_pdump.c
@@ -283,7 +283,7 @@ pdump_register_rx_callbacks(enum pdump_version ver,
 				PDUMP_LOG_LINE(ERR,
 					"failed to add rx callback, errno=%d",
 					rte_errno);
-				return rte_errno;
+				return -rte_errno;
 			}
 
 			memset(&pdump_stats->rx[port][qid], 0, sizeof(struct rte_pdump_stats));
@@ -345,7 +345,7 @@ pdump_register_tx_callbacks(enum pdump_version ver,
 				PDUMP_LOG_LINE(ERR,
 					"failed to add tx callback, errno=%d",
 					rte_errno);
-				return rte_errno;
+				return -rte_errno;
 			}
 			memset(&pdump_stats->tx[port][qid], 0, sizeof(struct rte_pdump_stats));
 		} else if (operation == DISABLE) {
-- 
2.53.0


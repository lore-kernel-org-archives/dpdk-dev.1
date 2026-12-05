Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A099C606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=U+KtpxRL
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0772440E01;
	Sat,  5 Dec 2026 21:52:32 +0100 (CET)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com
 [209.85.214.169])
 by mails.dpdk.org (Postfix) with ESMTPS id C544940DF5
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:28 +0100 (CET)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f020d0169eso10776195ad.0
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503947;
 x=1797108747; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J2FnJ0axfael9D5xI0wegUhxabe7Y1N58Klzej8bs7o=;
 b=U+KtpxRLd2JQyBLkKpiT1Zx9MluA2cLwQHnPG2fF7cFtAbuf8oKwcKdd1/ZPLWj9oD
 7dVz9I4ISY2QFze+Wme67yBn21andHnb2Aq0dtmiM4rTL9WoasA/DnzvaDiZp6PUZnzk
 j9erYDid10FxXO0pJEr3FtAS4ymWfXosXJLkuFfHK8e6locR/5YbrlaC1vtEfTryRoK1
 sjSC8Ps8eCqvKz760sdwYdPbzTKK2ckOEBQvBa+5kOGR+TfajmbNHUC/+Rh7UE6cIUp8
 p9hmrWepFHq5cz10UDfzEB8x1g3/aauMhGrbIQomlSumHx/Fv4oBCZ+47MCw9+0RNbDH
 GT8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503947; x=1797108747;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J2FnJ0axfael9D5xI0wegUhxabe7Y1N58Klzej8bs7o=;
 b=syQSxxVlq8JeyOmKDdRLDcSOdW3m8W4XAMmL6iktEq+Ou6uZhzKF6PwxABA6ccuHGA
 kw0Gm8uz/FF9NBPDzYcHjvWR7MkNsYRemAXhUfCHjoPxCSr6Q2qEMpSxSlzA0wV5sFBA
 s9FGe4wtvUicW/5lQwTTQeVQqHZcN0nevsenTmEmodUNnURArDEFz+7SOo1W/Tr+EWLW
 5NgzxtcW1WrZrIaaIDrV2zJlU3pAe+EVxfz75Rhx5jjJxZw+t/vPNu5WbToX12gDRR6a
 zqh5Um5a9PmIQTqDY+28jHHB6pdXvgvx7o7Z7Xd4Hhzcbbo5uagEYphz2tWaIhPaHRJJ
 oxOw==
X-Gm-Message-State: AB4q+uFAX9nqK9eNBPu8POCdfXCCr1DudSsY6G/UAxuNek66zBtGUUtD
 iy+49SvaLzfzDujiWzF8DzPTt3u+szxE4zyGNe+0U/WaLqqXZ2QifzpEaw7h7rWPq/b9hw5deyF
 fHm2c8S4=
X-Gm-Gg: AZFdTZfufE2YOEdDRNHzwwqHgdLYVsoqeSGPIQpEW3Cso0udQngn4iPWUQubQ9abXPJ
 DYtQW+NjjYHggKGtZM0HjPJg7WLOEmvfqOaFFnJAeF2NySCm5mSHfaFCdE+5ub2zi88kjM9cRgd
 /grdKNNNHOEqbsiY5s73eU/9atDNSP2o3xomFwfKElqzP7MbP/VDQxrdsWAoS1G5bnBJcoUEy2B
 pYCA1Y3HRpAawhgAEaSn5GvQTLqL6P6gYBLLB1LjKKXNZzoo7DK4ga4IscQlb815Qrz71oHpLDJ
 A5UrbIYJoFCjJWEA0u/NRbLLNbaqLZOc1FuSxa078BNfssoNUOZm2r65Dz1rgxxJ8QDeYo3ZZwx
 yGmOPvAzONvAz+l0yQ3UaxQGYiQcz9ihyz2FltWkv79mMXlAfYUbE3CeaPDIMpAnZJcNyORGZcN
 0VA17p79+vgnxx1eYL3EPheSjUe2ZAuwjkj2pDtMxlo+ZfG0Yrwcttq8ZebL9Tl7Y1Ps/StD/jm
 +hyii2ngmmALLSosvI5UKpG626lSgxGz0ptm3uWZ9pBIF2l4nYUqhOi6dYzqF5qjRft9Z48MW3u
 uSsHs+8s+EcDSjzHGBXshVXPw8qVRuAKo3WGXZbnU18VfixYB2xtYMZA/lTRRomzrkPeW3yPlu2
 EE3TgWcB9zAQEYg==
X-Received: by 2002:a17:90b:390a:b0:3b4:1bf1:9894 with SMTP id
 98e67ed59e1d1-3b5e0639662mr5358411a91.33.1796503947498; 
 Sat, 05 Dec 2026 12:52:27 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:26 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Kishore Padmanabha <kishore.padmanabha@broadcom.com>,
 Ajit Khaparde <ajit.khaparde@broadcom.com>,
 Lance Richardson <lance.richardson@broadcom.com>
Subject: [PATCH v5 02/68] net/bnxt: propagate devargs parsing errors
Date: Sat,  5 Dec 2026 12:49:33 -0800
Message-ID: <20261205205221.1131118-3-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205205221.1131118-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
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

bnxt_parse_dev_args() placed the "err" label immediately after the last
"goto err", in the middle of the fall-through path, so the jump skipped
nothing. The seven handlers that follow it ran even when an earlier
argument had already failed to parse, and their return values were
discarded, so a bad value in any of them was ignored entirely.

Move the label to just before the kvargs list is freed and check every
handler, so that parsing stops at the first bad argument.

Fixes: 29ce7059e8e7 ("net/bnxt: check kvargs parsing")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/bnxt/bnxt_ethdev.c | 47 ++++++++++++++++++++++------------
 1 file changed, 30 insertions(+), 17 deletions(-)

diff --git a/drivers/net/bnxt/bnxt_ethdev.c b/drivers/net/bnxt/bnxt_ethdev.c
index 4ecd2effdf..fc417cda07 100644
--- a/drivers/net/bnxt/bnxt_ethdev.c
+++ b/drivers/net/bnxt/bnxt_ethdev.c
@@ -6379,65 +6379,78 @@ bnxt_parse_dev_args(struct bnxt *bp, struct rte_devargs *devargs)
 	if (ret)
 		goto err;
 
-err:
 	/*
 	 * Handler for "mpc" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,mpc=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_MPC,
-			   bnxt_parse_devarg_mpc, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_MPC,
+				 bnxt_parse_devarg_mpc, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "app-id" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,app-id=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_APP_ID,
-			   bnxt_parse_devarg_app_id, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_APP_ID,
+				 bnxt_parse_devarg_app_id, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "ieee-1588" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,ieee-1588=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_IEEE_1588,
-			   bnxt_parse_devarg_ieee_1588, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_IEEE_1588,
+				 bnxt_parse_devarg_ieee_1588, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "cqe-mode" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,cqe-mode=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_CQE_MODE,
-			   bnxt_parse_devarg_cqe_mode, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_CQE_MODE,
+				 bnxt_parse_devarg_cqe_mode, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "representor" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,representor=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_REPRESENTOR,
-			   bnxt_parse_devarg_representor_mode, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_REPRESENTOR,
+				 bnxt_parse_devarg_representor_mode, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "scalar-mode" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,scalar-mode=1"
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_SCALAR_MODE,
-			   bnxt_parse_devarg_scalar_mode, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_SCALAR_MODE,
+				 bnxt_parse_devarg_scalar_mode, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "app-instance-id" devarg.
 	 * Invoked as for ex: "-a 000:00:0d.0,app-instance-id=1"
 	 * This argument is required for enabling truflow hot upgrade feature.
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARD_APP_INST_ID,
-			   bnxt_parse_devarg_app_instance_id, bp);
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARD_APP_INST_ID,
+				 bnxt_parse_devarg_app_instance_id, bp);
+	if (ret)
+		goto err;
 
 	/*
 	 * Handler for "func-error-support" devarg.
 	 * Invoked as for ex: "-a 0000:00:0d.0,func-error-support=1"
 	 * Opt-in only; default is off.
 	 */
-	rte_kvargs_process(kvlist, BNXT_DEVARG_FUNC_ERROR_SUPPORT,
+	ret = rte_kvargs_process(kvlist, BNXT_DEVARG_FUNC_ERROR_SUPPORT,
 			   bnxt_parse_devarg_func_error_support, bp);
-
+err:
 	rte_kvargs_free(kvlist);
 	return ret;
 }
-- 
2.53.0


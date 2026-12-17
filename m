Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166AD606A323
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=L9aBBdzC
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 9138740626;
	Thu, 17 Dec 2026 21:28:53 +0100 (CET)
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com
 [IPv6:2607:f8b0:4864:20::430])
 by mails.dpdk.org (Postfix) with ESMTPS id 176334061C
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:28:50 +0100 (CET)
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8e9fb9ca464so562988b3a.3
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539329;
 x=1798144129; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yksmhecgBVUVvsv8xB7/GqJR1+1S8IOsXBIXTZWc5dU=;
 b=L9aBBdzCOR4Wbwo5d5uA7/v0OK9uwVz5eOrT0uMEvQM+XBlLNojFnHFCQs64Rl8ziu
 K9b8tEOTjC1RYGR9OPpC9vdSzHG/GUt8l00K7gUZ/ADhZvJoreefzz2pSWKn6QzYo3cv
 wXeA/lK4fdGa2xASSi2EoThGJrlqgf5p6rHCtm01Od1O8Mzx/K7NBs1Sg3YU2P/b0hA7
 uZK0KtA+IkHiEa2aSXqiHaivD5+FmgUnVqTms19hRXABDw3ShhWSjbRj10EdT45TvekX
 ZPc+diiogsKCtNLowZy9ZNNIIF1r/kIKI/JfpAvxsFKOh/pT3FjSK5hCzrvSO10nG3aD
 ukfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539329; x=1798144129;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yksmhecgBVUVvsv8xB7/GqJR1+1S8IOsXBIXTZWc5dU=;
 b=uo26QWP6G2BgOlFMkczpeDrExc/+1enuc44qJCelt4yHOZikg3E4WilxswVVHiB+9m
 hOvi83kmB2xrgXyITkck8/EbvbMU0gbnDxJ06WwIr6+90PDAb2IV96IovsC/WtuW9VJW
 L590OObeU2VpW2yMgcmBVjbw8nBahBaI0IMAj+N4xc0/0aoEnyx4clUuhHe1JTfdZb4b
 Eq46s4CfGGuFcDM5byfKwEKpMQkDV5Mu3kQ+/qO1x2IccYAQy7aXjnCkmkVz3TnTwscJ
 PXXI61poKtjRiJ1w3smTduoQ2XolW75YOXmMHkc72QE2/Hb0CwpGBQuJJKBRZ2GIO/lD
 EVzg==
X-Gm-Message-State: AB4q+uE0ASxeH0l9CZvBLIhHeguBSpPgoLT0MPcLk9WW4kX9zEjdU1NL
 mSKBv7VZD5ECZUp+Nc9RgmobKo16OSA+mazT3uaML5QEyyJbnay9nslhBvAIKoMzz/tVXKrRnqC
 fhbmg0w0=
X-Gm-Gg: AZFdTZdPyeZQJDHmRt09UNBYY1dBj9mRIiM4h2kAyj5/kHvX0hxKz9lOhvAm7XQiQSd
 AutV5EbAz1T35GZoK/8KaVwm/eI/Oan0fDDiNemGT9e46KcwgGrlPhYbUMtnVBqr4m66kUQX1AS
 21E2pjNmdjz2CghPcTX4iB0LuUd8Q5EwoWGL3a/LIiClTYXGZbezCfRl7ThoJUaj4DngSntzgl4
 eHKsSsCmpzLnplmmVOOYTLNJzXi2kr+t47DZG5o/TYW31FMIk39zs0cEFEATyIvu42yzMmQHqxt
 qCzUrK2hJLXooEiDYcCN42h5VqINcYNexzZbrg+5Ni93tCYX2Ek9poS8z3lbEx/wRyO7wdvgFfz
 i5ca5hmfofZ++h5gJMnfkbRGr48MWn/2PvlwJNnkYsCblbi48Upbr9S0IJsVL8QufFeZXOgDh0W
 G4eGS1WKYoIxvTuZm0HCeZvZcJYNnQIuQpacAsS2KT5S0zGuKrZMOyRpBuxY0bI46AXqoIAAFnh
 QrdldIrJFP6RZ4GOUOsl4r3071M+FnnBdbUB9m8UTU9VCDfw00NRuYJwFzIZJIH1RZYymJ99yhm
 ZiZ1R5+47LKUF2OsfCzqMEMtff/ZgWXy/y8ssV9KvmHPAcQbpMMMY/vyk/pwZHP6ayT/oCCipmw
 QnjHdwOUCHAQ7hA==
X-Received: by 2002:a05:6a00:4c94:b0:8e1:5a45:cfd1 with SMTP id
 d2e1a72fcca58-8f2123b19c8mr2478555b3a.46.1797539329457; 
 Thu, 17 Dec 2026 12:28:49 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.28.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:28:49 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Nithin Dabilpuram <ndabilpuram@marvell.com>,
 Kiran Kumar K <kirankumark@marvell.com>,
 Sunil Kumar Kori <skori@marvell.com>, Satha Rao <skoteshwar@marvell.com>,
 Harman Kalra <hkalra@marvell.com>, Satheesh Paul <psatheesh@marvell.com>
Subject: [PATCH v2 02/22] net/cnxk: fix flow error reporting arguments
Date: Thu, 17 Dec 2026 12:27:14 -0800
Message-ID: <20261217202845.1535754-3-stephen@networkplumber.org>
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

cnxk_flow_validate_common() and cnxk_flow_create_common() pass bad
arguments to rte_flow_error_set().

Three calls pass a value where the error type belongs, leaving
error->type outside enum rte_flow_error_type. The others get the code
wrong: the code is assigned to rte_errno so it must be positive, but
they pass -ENOMEM, a negative errno, or 0.

Validation failure also returned an NPC_ERR_* value to the
application, which is not an errno. Return the result of
rte_flow_error_set() so it agrees with rte_errno.

Bugzilla ID: 2415

Fixes: 8c009b4505e9 ("net/cnxk: support flow API")
Fixes: d11278e35b23 ("net/cnxk: generalise flow operations")
Fixes: c8647cd7f326 ("net/cnxk: add message on flow parsing failure")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/cnxk/cnxk_flow.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/net/cnxk/cnxk_flow.c b/drivers/net/cnxk/cnxk_flow.c
index d52c61fc3e..ae316bd666 100644
--- a/drivers/net/cnxk/cnxk_flow.c
+++ b/drivers/net/cnxk/cnxk_flow.c
@@ -892,15 +892,15 @@ cnxk_flow_validate_common(struct rte_eth_dev *eth_dev, const struct rte_flow_att
 	sz = ROC_NPC_MAX_ACTION_COUNT + ROC_NPC_ITEM_TYPE_END + 1;
 	free_allocs = plt_zmalloc(sz * sizeof(uint64_t), 0);
 	if (!free_allocs) {
-		rte_flow_error_set(error, -ENOMEM, RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
-				   "Failed to map flow data");
+		rte_flow_error_set(error, ENOMEM, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+				   "Failed to allocate flow data");
 		return -ENOMEM;
 	}
 	rc = cnxk_map_flow_data(eth_dev, attr, pattern, actions, &in_attr, in_pattern, in_actions,
 				&in_sample_action, &flowkey_cfg, &dst_pf_func, &npc_default_action,
 				is_rep, free_allocs, flow_flags);
 	if (rc) {
-		rte_flow_error_set(error, 0, RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
+		rte_flow_error_set(error, -rc, RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
 				   "Failed to map flow data");
 		goto clean;
 	}
@@ -908,8 +908,8 @@ cnxk_flow_validate_common(struct rte_eth_dev *eth_dev, const struct rte_flow_att
 	rc = roc_npc_flow_parse(npc, &in_attr, in_pattern, in_actions, &flow);
 
 	if (rc) {
-		rte_flow_error_set(error, 0, rc, NULL,
-				   "Flow validation failed");
+		rc = rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+					"Flow validation failed");
 		goto clean;
 	}
 clean:
@@ -973,8 +973,8 @@ cnxk_flow_create_common(struct rte_eth_dev *eth_dev, const struct rte_flow_attr
 	sz = ROC_NPC_MAX_ACTION_COUNT + ROC_NPC_ITEM_TYPE_END + 1;
 	free_allocs = plt_zmalloc(sz * sizeof(uint64_t), 0);
 	if (!free_allocs) {
-		rte_flow_error_set(error, -ENOMEM, RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
-				   "Failed to map flow data");
+		rte_flow_error_set(error, ENOMEM, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+				   "Failed to allocate flow data");
 		return NULL;
 	}
 	memset(&in_sample_action, 0, sizeof(in_sample_action));
@@ -983,7 +983,7 @@ cnxk_flow_create_common(struct rte_eth_dev *eth_dev, const struct rte_flow_attr
 				&in_sample_action, &npc->flowkey_cfg_state, &dst_pf_func,
 				&npc_default_action, is_rep, free_allocs, flow_flags);
 	if (rc) {
-		rte_flow_error_set(error, rc, RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
+		rte_flow_error_set(error, -rc, RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
 				   "Failed to map flow data");
 		goto clean;
 	}
@@ -991,7 +991,8 @@ cnxk_flow_create_common(struct rte_eth_dev *eth_dev, const struct rte_flow_attr
 	flow = roc_npc_flow_create(npc, &in_attr, in_pattern, in_actions, dst_pf_func,
 				   npc_default_action, &errcode);
 	if (errcode != 0) {
-		rte_flow_error_set(error, errcode, errcode, NULL, roc_error_msg_get(errcode));
+		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+				   roc_error_msg_get(errcode));
 		goto clean;
 	}
 
-- 
2.53.0


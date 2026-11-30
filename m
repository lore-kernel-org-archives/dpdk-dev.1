Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E73606A330
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B8JjJOUz
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1D5EE40614;
	Mon, 30 Nov 2026 22:52:13 +0100 (CET)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by mails.dpdk.org (Postfix) with ESMTPS id 307BE40279
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:09 +0100 (CET)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8b600fae14dso4116523b3a.2
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075527;
 x=1796680327; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K/X+M33it7RztcgOUx5U9tcD5o03poHK3x8H532jwz0=;
 b=B8JjJOUztTZxT+RbmwHo9Ccdd2P8L50yZZ6dPGb5w4erYdldVkBQ/YC6nulWfBK4Vi
 0rOWtgjyywpZqjFfs9Q/54y2ImEDukL+v3vHEyfg0mFUSy51VTfm129QefJ3ydX+oFmi
 9H4wavFmC3xk0ZPXoBnxsc/8+BdLQK4mh6vfAr0lXfFixQF2Qd4mGXHB3UTTY2StYbzE
 APd7JEu9dFCBbeUcoHSaBkmPOW8yuUGH2Uw7aNs7J6g6+jU9xdzrc/hFKRr/UUUJG8Zz
 hlwMdD2Xi00d5DnxqYjrBoF4SNLBKTCQAg5MQ0N5wem/4Z+Wit3RypiE4Ps8qHHZIdky
 c5jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075527; x=1796680327;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=K/X+M33it7RztcgOUx5U9tcD5o03poHK3x8H532jwz0=;
 b=KcmM5jP2OTK3pmbai0rX1A1SF0QTDAKDIjAOwu/fMd+gKoTwFH4GOrTgipqpCDzfQ8
 ZafoYkq7mqNaEb9CHKj8vsjZSh1E53vYWEubkHfUm5L7FOyqt7bV4JNxgmZBcvvVwyYZ
 DQdAGs2XibxXfeXm4UczV27AnJoQs1KpKPCVilw39zRI6Q5Bge9iteZ4jOJLOFLcA0XK
 nD/c1Rj9JOPl/poOA3SnoTiyksWs8x7G79/l/hU+S2EmTAsuZOIoyB3xU0DDkF9NXs5j
 keKUGvTgnDQWKECLyV/J5nBVdn7c376BNBepUaokwnyId5TTqIxwDtWRmvqamYSRyi6S
 RP0w==
X-Gm-Message-State: APuU4Z9Sn9k/lazqW20WeEeq8MLEN4XAdCwnVk4J2BIgqobQ9Ma73nxs
 /+2X06YLVKcBzA9cmCMF+UHQcCUyCELZG/d5dMWoLL7AsUAp9sHa47tSPBhhvHKdgWNCFSrV27y
 onr3CUkU=
X-Gm-Gg: AZFdTZepvywSnrEfhmwc+vEwF70c3lgcvIiWRU11NxUZaUOyIH0v16dk0H8MuEN5hcK
 ORZc5mmJDCfRW0ClL8pBfhbi2pvDPQFX7jzcA66h7QmR90vBys7MDUMr08nzefA8wbpcxotjCKt
 KRQlwTPJsXWAZUmITAZVmnmEC1FriNN8lBhND0+gyy5xocM/Jh46I+8ZflM+6XwBGIs5hr4xtAy
 qZvrFbtJ5iNM2dHDWkd26qm7gtkbl3NrD+KYGZTdKXgxx9QaYLa2Ccmyr9Esa1VCtFBFY3rFWnR
 Fp6DNvqFKaqX9BlFili98e/DV5bfaXk1rpXnhtFHv0gQJ8oyzi1CtKnKUxURRb0fM0V2QKuL+DA
 bq9FnT3wiO/UBTo2GyRNxFVvS/KxLjPSEPgh+AoSIQvmHQgKbRPLLschS7S+uDchMKlQbpm7dMQ
 /HJrtuIs23EwmQa4ChOLnb+/dWtShQASKM8MiK6d+dNF1ZA0PBS2+yYfcDdj+/Vso7GqXiusZz/
 0HwNqoefJ77Z/xsORk3hxQhsksJCmjWbfS/dxw60lxUgRzx4qP8WwyJuBaKW8VmTVriKJ7v4OrQ
 cgkAVL9rAZ2ee8JYEJtRx26vpXCH5y2azkI0U7W62QAwNR1Lvgtll3wdX1u8qwPckAb4
X-Received: by 2002:a05:6372:a713:b0:3e2:2b76:bf20 with SMTP id
 adf61e73a8af0-4014d4579cdmr31436078637.51.1796075527612; 
 Mon, 30 Nov 2026 13:52:07 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:07 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Dariusz Sosnowski <dsosnowski@nvidia.com>, xuemingl@nvidia.com,
 14pwcse1224@uetpeshawar.edu.pk, stable@dpdk.org,
 Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 02/38] net/mlx5: fix unreachable code warnings
Date: Mon, 30 Nov 2026 13:49:08 -0800
Message-ID: <20261130215203.886245-3-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130215203.886245-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261130215203.886245-1-stephen@networkplumber.org>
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

From: Dariusz Sosnowski <dsosnowski@nvidia.com>

Building with clang and -Wunreachable-code produces warnings:

- In flow_verbs_discover_priorities()
    - With recent rdma-core versions, a condition is skipped
      because of goto statement under ifdefs for new version.
- In flow_hw_validate_rule_pattern() and
  flow_hw_validate_rule_actions()
    - On variable declarations inside switch at the beginning of
      switch blocks.

This patch silences these warnings.
First issue is resolved by reorganizing ifdef guards
to remove the need for goto.
Second issue is resolved by moving variable declarations
out of the switch block.

Bugzilla ID: 2140
Fixes: 1d47e9335e2f ("net/mlx5: improve Verbs flow priority discovery")
Fixes: 57c7b94301ee ("net/mlx5: add async flow operation validation")
Fixes: 179e70fd7ad2 ("net/mlx5: fix connection tracking state item validation")
Cc: xuemingl@nvidia.com
Cc: 14pwcse1224@uetpeshawar.edu.pk
Cc: stable@dpdk.org

Reported-by: Stephen Hemminger <stephen@networkplumber.org>
Signed-off-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
---
 drivers/net/mlx5/mlx5_flow_hw.c    | 17 ++++++++---------
 drivers/net/mlx5/mlx5_flow_verbs.c | 16 +++++++---------
 2 files changed, 15 insertions(+), 18 deletions(-)

diff --git a/drivers/net/mlx5/mlx5_flow_hw.c b/drivers/net/mlx5/mlx5_flow_hw.c
index 6e6bf07799..62482c911d 100644
--- a/drivers/net/mlx5/mlx5_flow_hw.c
+++ b/drivers/net/mlx5/mlx5_flow_hw.c
@@ -17351,6 +17351,11 @@ flow_hw_validate_rule_pattern(struct rte_eth_dev *dev,
 		pt_item++;
 
 	for (; pt_item->type != RTE_FLOW_ITEM_TYPE_END; pt_item++, items++) {
+		const struct rte_flow_item_ethdev *ethdev;
+		const struct rte_flow_item_tx_queue *tx_queue;
+		const struct rte_flow_item_conntrack *spec;
+		struct mlx5_txq_ctrl *txq;
+
 		if (pt_item->type != items->type)
 			return rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM,
 						  items, "Item type does not match the template");
@@ -17375,11 +17380,6 @@ flow_hw_validate_rule_pattern(struct rte_eth_dev *dev,
 						  items, "Item spec is required");
 
 		switch (items->type) {
-		const struct rte_flow_item_ethdev *ethdev;
-		const struct rte_flow_item_tx_queue *tx_queue;
-		const struct rte_flow_item_conntrack *spec;
-		struct mlx5_txq_ctrl *txq;
-
 		case RTE_FLOW_ITEM_TYPE_REPRESENTED_PORT:
 			ethdev = items->spec;
 			if (flow_hw_validate_target_port_id(dev, ethdev->port_id)) {
@@ -17486,7 +17486,10 @@ flow_hw_validate_rule_actions(struct rte_eth_dev *dev,
 	 * Configuration of masked actions is ignored.
 	 */
 	LIST_FOREACH(act_data, &hw_acts->act_list, next) {
+		const struct rte_flow_action_modify_field *mf;
+		const struct rte_flow_action_ethdev *ethdev;
 		const struct rte_flow_action *user_action;
+		enum rte_flow_action_type expected_type;
 
 		user_action = &actions[act_data->action_src];
 
@@ -17507,10 +17510,6 @@ flow_hw_validate_rule_actions(struct rte_eth_dev *dev,
 						  "Action requires configuration");
 
 		switch ((int)user_action->type) {
-		enum rte_flow_action_type expected_type;
-		const struct rte_flow_action_ethdev *ethdev;
-		const struct rte_flow_action_modify_field *mf;
-
 		case RTE_FLOW_ACTION_TYPE_INDIRECT:
 			expected_type = act_data->indirect.expected_type;
 			if (!flow_hw_valid_indirect_action_type(user_action, expected_type))
diff --git a/drivers/net/mlx5/mlx5_flow_verbs.c b/drivers/net/mlx5/mlx5_flow_verbs.c
index eb576f73d4..f404d2c739 100644
--- a/drivers/net/mlx5/mlx5_flow_verbs.c
+++ b/drivers/net/mlx5/mlx5_flow_verbs.c
@@ -50,14 +50,15 @@ struct ibv_spec_header {
  */
 static int
 flow_verbs_discover_priorities(struct rte_eth_dev *dev,
-			       const uint16_t *vprio, int vprio_n)
+			       const uint16_t *vprio __rte_unused,
+			       int vprio_n __rte_unused)
 {
 	struct mlx5_priv *priv = dev->data->dev_private;
 	struct {
 		struct ibv_flow_attr attr;
 		struct ibv_flow_spec_eth eth;
 		struct ibv_flow_spec_action_drop drop;
-	} flow_attr = {
+	} __rte_unused flow_attr = {
 		.attr = {
 			.num_of_specs = 2,
 			.port = (uint8_t)priv->dev_port,
@@ -79,16 +80,15 @@ flow_verbs_discover_priorities(struct rte_eth_dev *dev,
 			.type = IBV_FLOW_SPEC_ACTION_DROP,
 		},
 	};
-	struct ibv_flow *flow;
-	struct mlx5_hrxq *drop = priv->drop_queue.hrxq;
-	int i;
+	struct ibv_flow *flow __rte_unused;
+	struct mlx5_hrxq *drop __rte_unused = priv->drop_queue.hrxq;
+	int i __rte_unused;
 	int priority = 0;
 
 #if defined(HAVE_MLX5DV_DR_DEVX_PORT) || defined(HAVE_MLX5DV_DR_DEVX_PORT_V35)
 	/* If DevX supported, driver must support 16 verbs flow priorities. */
 	priority = 16;
-	goto out;
-#endif
+#else
 	if (!drop->qp) {
 		rte_errno = ENOTSUP;
 		return -rte_errno;
@@ -101,8 +101,6 @@ flow_verbs_discover_priorities(struct rte_eth_dev *dev,
 		claim_zero(mlx5_glue->destroy_flow(flow));
 		priority = vprio[i];
 	}
-#if defined(HAVE_MLX5DV_DR_DEVX_PORT) || defined(HAVE_MLX5DV_DR_DEVX_PORT_V35)
-out:
 #endif
 	DRV_LOG(INFO, "port %u supported flow priorities:"
 		" 0-%d for ingress or egress root table,"
-- 
2.53.0


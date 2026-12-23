Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C698606A33A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 16:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wi78hljZ
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 23D834024A;
	Wed, 23 Dec 2026 17:37:05 +0100 (CET)
Received: from mail-pg1-x535.google.com (mail-pg1-x535.google.com
 [IPv6:2607:f8b0:4864:20::535])
 by mails.dpdk.org (Postfix) with ESMTPS id A9B9E4024A
 for <dev@dpdk.org>; Wed, 23 Dec 2026 17:37:03 +0100 (CET)
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-ccca948203aso853610a12.3
 for <dev@dpdk.org>; Wed, 23 Dec 2026 08:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798043822; x=1798648622; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gnUKS7jhb1kew5ygZ2EF/uQkMXNWgXrazWdDMZ/Cp+o=;
 b=Wi78hljZZsrP00IPvFZOXwIHV0MCS5Cbg0vG/KByzDRJmcTqNpadbprDh1XRLsELNy
 oW/66XvGfOKXfTu+EFrTYwmPgmxj9ObTh+LFIHTMD+Qp8vv40ml31IaaW/ONB01pMWyq
 mW20K4/NyrXg5RrY7hozNezywIEG4RvRdGmoAzinkahRwDW9NZ4Xge+9AG4vbIwa9ELS
 GFgs5pfZPFKgLVX0hIgvM61eVxn4eavNYibytkeLo0w5+rDuNS/vJ3EQKQnbz4u5VSbE
 A9EmDH1Nv0RWURe2/2iEqKG81zfVvieUeqXp7e5RLG0pv0Yc7/xGLS+vaOdfvE/XPMep
 mDIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798043822; x=1798648622;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gnUKS7jhb1kew5ygZ2EF/uQkMXNWgXrazWdDMZ/Cp+o=;
 b=tdrCYO1jXopgL1Z9TcmFkQeAbP/sQ0J/aepvwb4IR67bJLb0k7HHEef5oFonuvZ4Ze
 EUEqnSuyL0w8Sxf4gVGdF3Iz/RHCQWiQVHbNssxAxMS+wkzyNnVHWRdaZDSdqyJeAHXW
 IxaLhvnslCwPhoNNVbwrGpZFA+IbvysU+PVxTTXSUX5oMcmd7g1KAM6uTAOGpD/jLwoB
 bF8GqaD4vdDTKu9uOOf2VRrnH+vcLqfcZAPtjHOnHaM/1xMQOty7BTxJZ8nBWkUcYNdL
 dQWc862Cijmu3dlKEEUc1sICkWG+5RTOgy7+GL35c/1GQ9qthBM8GV00cP42TJPKyO+t
 6DNA==
X-Gm-Message-State: AB4q+uHoWS9tvYIoRYR8NuFZh4aGoHkoD2J9NVYunckuq8NfJ9RBYUA9
 fjw0tQou1aJyvJSt1cF1m7JTw0AuBml/pFp1DeqhQ0YxINVddk52xdAS
X-Gm-Gg: AZFdTZc54JWOXoA3pgmGEy3VfDLhy7AV1SQTREym4O/Y2vWtkbCFRphW04Fn14IlshE
 uHuKjWqjDQrqYbgmCe+nVnuWF27QQU3HswUWRa4zuIAmODi6JVtuwIJg2Z/UovtIP2sz4AnB/15
 nzXSqhIv0anavl8vk4Yd6Ltxfg6kM1KPl/nGfhUp519oDK+zylbyZyT75zTxPZxdtnuLfSlsp3T
 95DtCF35oUeseJkBCY7QIsBE91SOH6blXdXmQ6dyeU/WieXN+naCQA6tljJaOhZW542H4FIvTfB
 SVFjKk2RXNPxrsi9qe3SQXNQfcHo8yns3D66oB9+5CMIq6Px4mqTHPAyriz5hOHToW31BXOlAji
 UOSkRk7bCny/vuPma30uAbCL5DJ9R8I0wgtiigYbObFaGgSz6RSvXmf+efAD/I3tuwmNoD6BaAY
 sWG+c7MQDa3eFXK5eDkg9TvlNWMz4hexaLCfIsucvre2EV7b37k5lX52t03osQnvyZ9F0mTGDp8
 dRDh/R90DlHA+76YutHUtQZZ0BmlyRKUbVWNoNeINPa4BkZ0zRGKR2qGtsXA9O8vXCfrf+NQJuw
 a0qdsBItE7v4C/QWTYjAKIZWBjz1RAS3S3w2UNZecfGxCrLVHcwy4fx8FH+Akm9iDYsjllObsw4
 ChHxB0w==
X-Received: by 2002:a05:6a21:9190:b0:426:56f3:90a with SMTP id
 adf61e73a8af0-430dabf0b24mr5804948637.2.1798043822124; 
 Wed, 23 Dec 2026 08:37:02 -0800 (PST)
Received: from Dell3240 (mail.forbuysw.info. [66.175.223.235])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce457d9a571sm1687466a12.24.2026.12.23.08.36.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:37:01 -0800 (PST)
From: Zhang Tengfei <zhtfdev@gmail.com>
To: Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang <zaiyuwang@trustnetic.com>
Cc: dev@dpdk.org, stephen@networkplumber.org,
 Zhang Tengfei <zhtfdev@gmail.com>, stable@dpdk.org
Subject: [PATCH 2/2] net/txgbe: fix queue index truncation in FDIR rules
Date: Thu, 24 Dec 2026 00:36:36 +0800
Message-ID: <20261223163636.43118-3-zhtfdev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223163636.43118-1-zhtfdev@gmail.com>
References: <20261223163636.43118-1-zhtfdev@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The FDIR parser stored the 16-bit queue index in an 8-bit field
before checking it against the configured Rx queue count. This could
turn an invalid index such as 256 into queue 0. The VF path skipped
the check entirely.

Validate the QUEUE action configuration in the common action parser
before storing the index for both normal and tunnel rules.

Fixes: b973ee26747a ("net/txgbe: parse flow director filter")
Cc: stable@dpdk.org
Signed-off-by: Zhang Tengfei <zhtfdev@gmail.com>
---
 drivers/net/txgbe/txgbe_flow.c | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/drivers/net/txgbe/txgbe_flow.c b/drivers/net/txgbe/txgbe_flow.c
index 39d94eb1ea..f8a504d635 100644
--- a/drivers/net/txgbe/txgbe_flow.c
+++ b/drivers/net/txgbe/txgbe_flow.c
@@ -1306,7 +1306,8 @@ txgbe_parse_l2_tn_filter(struct rte_eth_dev *dev,
 
 /* Parse to get the attr and action info of flow director rule. */
 static int
-txgbe_parse_fdir_act_attr(const struct rte_flow_attr *attr,
+txgbe_parse_fdir_act_attr(const struct rte_eth_dev *dev,
+			  const struct rte_flow_attr *attr,
 			  const struct rte_flow_action actions[],
 			  struct txgbe_fdir_rule *rule,
 			  struct rte_flow_error *error)
@@ -1363,7 +1364,11 @@ txgbe_parse_fdir_act_attr(const struct rte_flow_attr *attr,
 	}
 
 	if (act->type == RTE_FLOW_ACTION_TYPE_QUEUE) {
-		act_q = (const struct rte_flow_action_queue *)act->conf;
+		act_q = act->conf;
+		if (act_q == NULL || act_q->index >= dev->data->nb_rx_queues)
+			return rte_flow_error_set(error, EINVAL,
+					RTE_FLOW_ERROR_TYPE_ACTION_CONF,
+					act_q, "Invalid Rx queue index");
 		rule->queue = act_q->index;
 	} else { /* drop */
 		/* signature mode does not support drop action. */
@@ -1528,7 +1533,7 @@ txgbe_fdir_parse_flow_type(struct txgbe_atr_input *input, u8 ptid, bool tun)
  * Item->last should be NULL.
  */
 static int
-txgbe_parse_fdir_filter_normal(struct rte_eth_dev *dev __rte_unused,
+txgbe_parse_fdir_filter_normal(struct rte_eth_dev *dev,
 			       const struct rte_flow_attr *attr,
 			       const struct rte_flow_item pattern[],
 			       const struct rte_flow_action actions[],
@@ -2134,7 +2139,7 @@ txgbe_parse_fdir_filter_normal(struct rte_eth_dev *dev __rte_unused,
 
 	txgbe_fdir_parse_flow_type(&rule->input, 0, false);
 
-	return txgbe_parse_fdir_act_attr(attr, actions, rule, error);
+	return txgbe_parse_fdir_act_attr(dev, attr, actions, rule, error);
 }
 
 /**
@@ -2163,7 +2168,8 @@ txgbe_parse_fdir_filter_normal(struct rte_eth_dev *dev __rte_unused,
  * END
  */
 static int
-txgbe_parse_fdir_filter_tunnel(const struct rte_flow_attr *attr,
+txgbe_parse_fdir_filter_tunnel(struct rte_eth_dev *dev,
+			       const struct rte_flow_attr *attr,
 			       const struct rte_flow_item pattern[],
 			       const struct rte_flow_action actions[],
 			       struct txgbe_fdir_rule *rule,
@@ -2892,7 +2898,7 @@ txgbe_parse_fdir_filter_tunnel(const struct rte_flow_attr *attr,
 
 	txgbe_fdir_parse_flow_type(&rule->input, ptid, true);
 
-	return txgbe_parse_fdir_act_attr(attr, actions, rule, error);
+	return txgbe_parse_fdir_act_attr(dev, attr, actions, rule, error);
 }
 
 static int
@@ -2911,7 +2917,7 @@ txgbe_parse_fdir_filter(struct rte_eth_dev *dev,
 	if (!ret)
 		goto step_next;
 
-	ret = txgbe_parse_fdir_filter_tunnel(attr, pattern,
+	ret = txgbe_parse_fdir_filter_tunnel(dev, attr, pattern,
 					actions, rule, error);
 	if (ret)
 		return ret;
@@ -2928,9 +2934,6 @@ txgbe_parse_fdir_filter(struct rte_eth_dev *dev,
 	    fdir_conf->mode != rule->mode)
 		return -ENOTSUP;
 
-	if (rule->queue >= dev->data->nb_rx_queues)
-		return -ENOTSUP;
-
 	return ret;
 }
 
-- 
2.53.0


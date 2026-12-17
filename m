Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B0F606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DHjVhmHU
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D24714063D;
	Thu, 17 Dec 2026 21:28:54 +0100 (CET)
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com
 [IPv6:2607:f8b0:4864:20::430])
 by mails.dpdk.org (Postfix) with ESMTPS id 3956D40623
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:28:52 +0100 (CET)
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8e1602a5d15so542743b3a.2
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539331;
 x=1798144131; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=41HPqZ6JeypU76evg8FFrJTup6BZQ04OoNHxN+dUR/8=;
 b=DHjVhmHUfAiTBCUZEgccOuzyG7mQKSa9FYV3H7RN36Em2tutypL+bIXgyOxn9D8UCU
 xZ97wOx4zGcJ6fC2jx1x+0puCJvWwC2Dbb49pvMmajku7ALZuIv5AFkiUBeV7tNgpHkm
 K85PAFBDEJ9cua+tpYsoYSMqKfcS3Kxd6w32oTLzviLv4Zh4fzy3EkWXo9gJnExSYRkH
 8rz97gaLLtA7pZ/jT/ZMhxkZIRa+sMee5n1g8INaX7RNMYww0gmXFKiSJFC0crvc+uYb
 TF1P+Ou62i8S1J+MxuzXGVGKRBGhdS/A3f9zCRVHfXuVUMBfiKevv1SJ8VeojcDUm+ok
 TxeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539331; x=1798144131;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=41HPqZ6JeypU76evg8FFrJTup6BZQ04OoNHxN+dUR/8=;
 b=aMRTVDH8PFFng94p5+Rxil7gkVkFe2pTEigmy+QVypqlLmg6CyDSFGT7dOfIPjmGPo
 4S/XKmF+h1TEiu1vJhBdpLogDsY5GRIOkv/T2MOF4ylwWJWZ40uZR8f48zhYDiCkFulJ
 rs4Br4fQ0NbBmyQtoGSMKCzjXHgcPvMbbaDpZhGRBTqZrSgO2JfanIfhO8yWWRlu+k8A
 hb5I4Nqy3M9CCUEjAP14l9e5OnS9ibJnkiK0QbXBIjVq3yTeLUHkbVYW4zjgpGDkyZop
 uLG11AMdheL3luf2t9mt2stY1t8JAbk2wNgTGtsqUDIQcbsQDW+1ngXrX4JwjCJ8V0Bh
 upRw==
X-Gm-Message-State: AB4q+uGuTAhg3T+HmzPmZMe/nYZ/o1JeW8kdaEQjmOiFvZPiS2jyL65m
 tfIhh90609sQv9Awav75KCSrZue79+XbU65xcrdhx9m9Jdn3zmWbrcuJSiMiT7RpWKU9xUSKbCX
 RRhrHQ0U=
X-Gm-Gg: AZFdTZcTZJqZKWCityPAUsIbYlDB0kZb7cIKGM4KD1tfHxnBd4REeTtOBGaVd6DNSyF
 HF6HHVzBt7jf+F8eyhnb1vCpfR52+4xTxC2vQy5x0pH9HdqF0iLJDjcOdDYUOErm+lgPb7f0/57
 4BAdO+ORZq/YV4KpDcKuYllEs++1EPmU72BqbH9aET8qeASvcjbDC5Ogee9b2FUs/VuEd56T4SI
 xFNgrJEB9xQXc3kSnhdbFr8kAnn3Jj64D16cYLjBlO3NKtk/77d1+6Vr7BbauTt5CWDhz2al356
 Vpvc+D44tVawC8JxnFqiPIPtmHSpQ25XW/szCegQPxtNEoNz6cpMVvRiQIr46H/GNA3VpAnQ22R
 haA5nSKObYtWmf6/mY7X9eVgWxMjm9iUPxhDZDVvkiIJAu4ERjtb8g4O94AZg0E9t1f1/L3/86C
 m/2RADHjTWM7hvm+JgUvIRl9vjGDzM5x3zET+Caeg0vrcjNa7SC28oUKTP8T2MQRdeZCavrtXdS
 Trglhm7W0Zy0S0shJ81sGLcjTGXJbFgYCCGDiBnFkt63JBZj1vA+wftxk9e6m8AyQOEOyjSp4NU
 qTRQHNUqFjhphXttGyJUmgHlyQ9U2k4p9oj6BoL9aaBhPsIV/579FbZHJUwO4pokS6dPFPXwUq+
 ldBBGe8CXe5+XGA==
X-Received: by 2002:a05:6a00:88f:b0:8e2:dd61:31bc with SMTP id
 d2e1a72fcca58-8f210ee6d63mr2213006b3a.27.1797539330675; 
 Thu, 17 Dec 2026 12:28:50 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.28.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:28:50 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Nithin Dabilpuram <ndabilpuram@marvell.com>,
 Kiran Kumar K <kirankumark@marvell.com>,
 Sunil Kumar Kori <skori@marvell.com>, Satha Rao <skoteshwar@marvell.com>,
 Harman Kalra <hkalra@marvell.com>, Akhil Goyal <gakhil@marvell.com>,
 Satheesh Paul <psatheesh@marvell.com>, Jerin Jacob <jerinj@marvell.com>,
 Rakesh Kudurumalla <rkudurumalla@marvell.com>
Subject: [PATCH v2 03/22] net/cnxk: fix remaining flow error reporting
Date: Thu, 17 Dec 2026 12:27:15 -0800
Message-ID: <20261217202845.1535754-4-stephen@networkplumber.org>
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

The rest of the cnxk flow paths pass a bad error code to
rte_flow_error_set(). The code is assigned to rte_errno so it must be
positive, but these pass a negative errno, a negated literal, or a
value that is only negative on some paths.

Worse, five of the representor ops report "Represented VF not active
yet" and then return 0, so the application is told the operation
succeeded. Return the failure instead. The same path in
cnxk_rep_flow_create() is correct since it returns a NULL handle.

Bugzilla ID: 2415

Fixes: d11278e35b23 ("net/cnxk: generalise flow operations")
Fixes: aebe8cf310cc ("net/cnxk: create flow on representor ports")
Fixes: 04fb6c74a1d4 ("net/cnxk: support remaining flow operations on representor")
Fixes: 14598b31ed7c ("net/cnxk: add MACsec session and flow configuration")
Fixes: 9d29cd6dc87d ("net/cnxk: support flow API on CN20K")
Fixes: 58397fedc63b ("net/cnxk: support meter action to flow create")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/cnxk/cn10k_flow.c       |  2 +-
 drivers/net/cnxk/cn20k_flow.c       |  2 +-
 drivers/net/cnxk/cnxk_flow.c        |  4 +--
 drivers/net/cnxk/cnxk_flow_common.c |  4 +--
 drivers/net/cnxk/cnxk_rep_flow.c    | 42 ++++++++++++++---------------
 5 files changed, 27 insertions(+), 27 deletions(-)

diff --git a/drivers/net/cnxk/cn10k_flow.c b/drivers/net/cnxk/cn10k_flow.c
index 02bc002507..685be75cbd 100644
--- a/drivers/net/cnxk/cn10k_flow.c
+++ b/drivers/net/cnxk/cn10k_flow.c
@@ -126,7 +126,7 @@ cn10k_flow_destroy(struct rte_eth_dev *eth_dev, struct rte_flow *rte_flow,
 	if (cnxk_eth_macsec_sess_get_by_sess(dev, (void *)flow) != NULL) {
 		rc = cnxk_mcs_flow_destroy(dev, (void *)flow);
 		if (rc < 0)
-			rte_flow_error_set(error, rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+			rte_flow_error_set(error, -rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
 					   "Failed to free mcs flow");
 		return rc;
 	}
diff --git a/drivers/net/cnxk/cn20k_flow.c b/drivers/net/cnxk/cn20k_flow.c
index ff6e220103..c116d78424 100644
--- a/drivers/net/cnxk/cn20k_flow.c
+++ b/drivers/net/cnxk/cn20k_flow.c
@@ -126,7 +126,7 @@ cn20k_flow_destroy(struct rte_eth_dev *eth_dev, struct rte_flow *rte_flow,
 	if (cnxk_eth_macsec_sess_get_by_sess(dev, (void *)flow) != NULL) {
 		rc = cnxk_mcs_flow_destroy(dev, (void *)flow);
 		if (rc < 0)
-			rte_flow_error_set(error, rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+			rte_flow_error_set(error, -rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
 					   "Failed to free mcs flow");
 		return rc;
 	}
diff --git a/drivers/net/cnxk/cnxk_flow.c b/drivers/net/cnxk/cnxk_flow.c
index ae316bd666..457955f6d2 100644
--- a/drivers/net/cnxk/cnxk_flow.c
+++ b/drivers/net/cnxk/cnxk_flow.c
@@ -1025,8 +1025,8 @@ cnxk_flow_destroy_common(struct rte_eth_dev *eth_dev, struct roc_npc_flow *flow,
 
 	rc = roc_npc_flow_destroy(npc, flow);
 	if (rc)
-		rte_flow_error_set(error, rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
-				   "Flow Destroy failed");
+		rc = rte_flow_error_set(error, EIO, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+					"Flow Destroy failed");
 	return rc;
 }
 
diff --git a/drivers/net/cnxk/cnxk_flow_common.c b/drivers/net/cnxk/cnxk_flow_common.c
index 14ac3b5b65..348bc964c8 100644
--- a/drivers/net/cnxk/cnxk_flow_common.c
+++ b/drivers/net/cnxk/cnxk_flow_common.c
@@ -166,7 +166,7 @@ cnxk_flow_create(struct rte_eth_dev *eth_dev, const struct rte_flow_attr *attr,
 			mtr = (const struct rte_flow_action_meter *)actions[i].conf;
 			rc = cnxk_mtr_configure(eth_dev, actions);
 			if (rc) {
-				rte_flow_error_set(error, rc, RTE_FLOW_ERROR_TYPE_ACTION, NULL,
+				rte_flow_error_set(error, -rc, RTE_FLOW_ERROR_TYPE_ACTION, NULL,
 						   "Failed to configure mtr ");
 				return NULL;
 			}
@@ -178,7 +178,7 @@ cnxk_flow_create(struct rte_eth_dev *eth_dev, const struct rte_flow_attr *attr,
 	    cnxk_eth_macsec_sess_get_by_sess(dev, actions[0].conf) != NULL) {
 		rc = cnxk_mcs_flow_configure(eth_dev, attr, pattern, actions, error, &mcs_flow);
 		if (rc) {
-			rte_flow_error_set(error, rc, RTE_FLOW_ERROR_TYPE_ACTION, NULL,
+			rte_flow_error_set(error, -rc, RTE_FLOW_ERROR_TYPE_ACTION, NULL,
 					   "Failed to configure mcs flow");
 			return NULL;
 		}
diff --git a/drivers/net/cnxk/cnxk_rep_flow.c b/drivers/net/cnxk/cnxk_rep_flow.c
index 1b013ce598..ae68cea9de 100644
--- a/drivers/net/cnxk/cnxk_rep_flow.c
+++ b/drivers/net/cnxk/cnxk_rep_flow.c
@@ -580,7 +580,7 @@ cnxk_rep_flow_create(struct rte_eth_dev *eth_dev, const struct rte_flow_attr *at
 
 	/* If representor not representing any active VF, return 0 */
 	if (!rep_dev->is_vf_active) {
-		rte_flow_error_set(error, -EAGAIN, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+		rte_flow_error_set(error, EAGAIN, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
 				   "Represented VF not active yet");
 		return 0;
 	}
@@ -592,19 +592,19 @@ cnxk_rep_flow_create(struct rte_eth_dev *eth_dev, const struct rte_flow_attr *at
 	if (!rc || adata.u.sval < 0) {
 		if (adata.u.sval < 0) {
 			rc = (int)adata.u.sval;
-			rte_flow_error_set(error, adata.u.sval, RTE_FLOW_ERROR_TYPE_UNSPECIFIED,
+			rte_flow_error_set(error, -adata.u.sval, RTE_FLOW_ERROR_TYPE_UNSPECIFIED,
 					   NULL, "Failed to validate flow");
 			goto fail;
 		}
 
 		flow = adata.u.data;
 		if (!flow) {
-			rte_flow_error_set(error, adata.u.sval, RTE_FLOW_ERROR_TYPE_UNSPECIFIED,
+			rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_UNSPECIFIED,
 					   NULL, "Failed to create flow");
 			goto fail;
 		}
 	} else {
-		rte_flow_error_set(error, rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+		rte_flow_error_set(error, -rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
 				   "Failed to create flow");
 		goto fail;
 	}
@@ -626,9 +626,9 @@ cnxk_rep_flow_validate(struct rte_eth_dev *eth_dev, const struct rte_flow_attr *
 
 	/* If representor not representing any active VF, return 0 */
 	if (!rep_dev->is_vf_active) {
-		rte_flow_error_set(error, -EAGAIN, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+		rte_flow_error_set(error, EAGAIN, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
 				   "Represented VF not active yet");
-		return 0;
+		return -rte_errno;
 	}
 
 	if (rep_dev->native_repte)
@@ -638,12 +638,12 @@ cnxk_rep_flow_validate(struct rte_eth_dev *eth_dev, const struct rte_flow_attr *
 	if (!rc || adata.u.sval < 0) {
 		if (adata.u.sval < 0) {
 			rc = (int)adata.u.sval;
-			rte_flow_error_set(error, adata.u.sval, RTE_FLOW_ERROR_TYPE_UNSPECIFIED,
+			rte_flow_error_set(error, -adata.u.sval, RTE_FLOW_ERROR_TYPE_UNSPECIFIED,
 					   NULL, "Failed to validate flow");
 			goto fail;
 		}
 	} else {
-		rte_flow_error_set(error, rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+		rte_flow_error_set(error, -rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
 				   "Failed to validate flow");
 	}
 
@@ -663,9 +663,9 @@ cnxk_rep_flow_destroy(struct rte_eth_dev *eth_dev, struct rte_flow *flow,
 
 	/* If representor not representing any active VF, return 0 */
 	if (!rep_dev->is_vf_active) {
-		rte_flow_error_set(error, -EAGAIN, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+		rte_flow_error_set(error, EAGAIN, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
 				   "Represented VF not active yet");
-		return 0;
+		return -rte_errno;
 	}
 
 	if (rep_dev->native_repte)
@@ -676,7 +676,7 @@ cnxk_rep_flow_destroy(struct rte_eth_dev *eth_dev, struct rte_flow *flow,
 		if (adata.u.sval < 0)
 			rc = adata.u.sval;
 
-		rte_flow_error_set(error, rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+		rte_flow_error_set(error, -rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
 				   "Failed to destroy flow");
 		goto fail;
 	}
@@ -696,14 +696,14 @@ cnxk_rep_flow_query(struct rte_eth_dev *eth_dev, struct rte_flow *flow,
 
 	/* If representor not representing any active VF, return 0 */
 	if (!rep_dev->is_vf_active) {
-		rte_flow_error_set(error, -EAGAIN, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+		rte_flow_error_set(error, EAGAIN, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
 				   "Represented VF not active yet");
-		return 0;
+		return -rte_errno;
 	}
 
 	if (action->type != RTE_FLOW_ACTION_TYPE_COUNT) {
 		rc = -ENOTSUP;
-		rte_flow_error_set(error, rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+		rte_flow_error_set(error, -rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
 				   "Only COUNT is supported in query");
 		goto fail;
 	}
@@ -716,7 +716,7 @@ cnxk_rep_flow_query(struct rte_eth_dev *eth_dev, struct rte_flow *flow,
 		if (adata.u.sval < 0)
 			rc = adata.u.sval;
 
-		rte_flow_error_set(error, rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+		rte_flow_error_set(error, -rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
 				   "Failed to query the flow");
 		goto fail;
 	}
@@ -737,9 +737,9 @@ cnxk_rep_flow_flush(struct rte_eth_dev *eth_dev, struct rte_flow_error *error)
 
 	/* If representor not representing any active VF, return 0 */
 	if (!rep_dev->is_vf_active) {
-		rte_flow_error_set(error, -EAGAIN, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+		rte_flow_error_set(error, EAGAIN, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
 				   "Represented VF not active yet");
-		return 0;
+		return -rte_errno;
 	}
 
 	if (rep_dev->native_repte)
@@ -750,7 +750,7 @@ cnxk_rep_flow_flush(struct rte_eth_dev *eth_dev, struct rte_flow_error *error)
 		if (adata.u.sval < 0)
 			rc = adata.u.sval;
 
-		rte_flow_error_set(error, rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+		rte_flow_error_set(error, -rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
 				   "Failed to destroy flow");
 		goto fail;
 	}
@@ -770,9 +770,9 @@ cnxk_rep_flow_dev_dump(struct rte_eth_dev *eth_dev, struct rte_flow *flow, FILE
 
 	/* If representor not representing any active VF, return 0 */
 	if (!rep_dev->is_vf_active) {
-		rte_flow_error_set(error, -EAGAIN, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+		rte_flow_error_set(error, EAGAIN, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
 				   "Represented VF not active yet");
-		return 0;
+		return -rte_errno;
 	}
 
 	if (rep_dev->native_repte)
@@ -783,7 +783,7 @@ cnxk_rep_flow_dev_dump(struct rte_eth_dev *eth_dev, struct rte_flow *flow, FILE
 		if (adata.u.sval < 0)
 			rc = adata.u.sval;
 
-		rte_flow_error_set(error, rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+		rte_flow_error_set(error, -rc, RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
 				   "Failed to destroy flow");
 		goto fail;
 	}
-- 
2.53.0


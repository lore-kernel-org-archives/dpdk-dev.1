Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4783D606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bO5cFehd
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8255A42DB1;
	Fri, 11 Dec 2026 19:30:31 +0100 (CET)
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com
 [209.85.210.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 56D2E4281D
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:28 +0100 (CET)
Received: by mail-pf1-f181.google.com with SMTP id
 d2e1a72fcca58-8e8f515955eso357090b3a.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013827;
 x=1797618627; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0JZg24SUne4LCwb9HekVvRPMQ7myXPjQck6iPvrW1Yk=;
 b=bO5cFehd5UHfN3dYtL64FV/rj9NwdY+FwynlyrEAqB6ngmSLCbh0h16AV9NS+PDW/j
 T40jL533pyLTNMHWXhBpHObRJVnjWHwKS3l3oX+jAiFMvCzln5LXhLuJ+JsAl9rPU3ed
 AgJW7ioUM1VR6Kd201LJ5yWqXd4qJHwInHGNOcJtSHr/GJ8+gmrYvkAC2aXjxAcZT2FF
 /mtHkza5FkevvOq0vyoCfFAiDv4OxB4penNxtOciNRhbKG2Hl4bGnmBzrQVwbYqi0tUv
 vEYERSQ2eBAwdjQbNV+v1SlzFkXaLVatFsK59pAjeZfY0dXbgaUazITqH7eCMA2lU1Yi
 GMkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013827; x=1797618627;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0JZg24SUne4LCwb9HekVvRPMQ7myXPjQck6iPvrW1Yk=;
 b=Hxuj8jIF2J7VvD8hUcD+8m8LEGdntCpBu+KjqptJHsSk19dfmnMwbkEVYpI4ViEvCe
 BNDmN8KX6eyDVFYyoA7/z1pvOD9wnofSexdHoqZXwQlu5jk+gqsypmI/6Sr/CNgx3FZq
 R1UkERmpLf3FcbQzejYvrP0zagBTxTczewEg1EwPwS4Vm/yrl2YtVg7idBpB1Wc/ogxv
 zGUp4QylntxHstqK//Tm2cDhJnc7rzDXF5+pOcmbcOtdSrDSeEdvQ7oTUwz/0JIMr+b+
 wz0nhNCSMkiWaTKaLUxEm9PeLSntbzr8PeOHxtqijqsUGyZ2HNTYgtgz/SRHWtu4QNhd
 csdg==
X-Gm-Message-State: AB4q+uEICxlscAcbIjGbzTjlGxkLQjqiV0iOCQExW8EbNrlq7gMYOJB8
 If3dV3/e8wO5hBe5lXd/5T83rj8n5c1Hw88oZhjtdYPfXRu9Ruo9Rqw2cKhf/LbVbaTOotDx2qe
 mXVIjmhM=
X-Gm-Gg: AZFdTZeiAwUe98Mbw5uJt9tDoDPDF+hUhTC7KjQIcXt7k8TJ+7741mePCklGeimMG2o
 6ZI3mMCFsgX3XaWQ5XHp0UGSKoPYst/OFL5shHH7t3kTrSMwlUcUFxHV4Kj+Isg8HphAaWUDpfY
 ZaTXUADUMKHk6zJ/gHj212ag4jUglCJdNo4SwfOvPfaFXXarvkOqo/kOSxKBf3WJO91WcB3xM8h
 XsNgkGYZ1lnM9P+gLGPM1wlWOWy8TxOcNdmE+70ToH6f5ju8NrwSQCfMAABDak4s5hvs8NQeXg9
 H2o9+k9c89yvkoH61qDwhoA4WVNDn+gF3/IF7ygauVIUFdxOggb8EH3MIrPF1Z2DHdBO7m4fopo
 lfg7PJnE/I+XJfA0CVgm4KiC9QE3y+A9/Z6NVSJQGHuDUs1q/zUSppvaRlb+mJLdw296I50TMhE
 pazZigbzdjKsGJ2hPpTuoOPEshdG4GwEO5LVHXTEzcNDQ+WLChqH6IHHJXDe54A1pIDLo9JAkpz
 qi6R+LnoWnE0eSYtSLU9VEhGtgt7ieSs0T1b4HwgdKIHyvIctO0hqW9b+yMDKU94ZGPZ7GbspTb
 0BYhseahXII9uXrtaJZ2ExIsFiZtaQpI2TlGIvQ4vRRRoSi6okDCoYFB1SJAHpg7cAIY
X-Received: by 2002:a17:90b:6ce:b0:3b4:a63:d55c with SMTP id
 98e67ed59e1d1-3b8ba81cb79mr2646419a91.30.1797013826574; 
 Fri, 11 Dec 2026 10:30:26 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:26 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 John Daley <johndale@cisco.com>, Hyong Youb Kim <hyonkim@cisco.com>
Subject: [PATCH 06/19] net/enic: remove redundant flow argument checks
Date: Fri, 11 Dec 2026 10:28:34 -0800
Message-ID: <20261211183019.955767-7-stephen@networkplumber.org>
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
 drivers/net/enic/enic_flow.c    | 75 ++++++++++++---------------------
 drivers/net/enic/enic_fm_flow.c | 51 +++++++---------------
 2 files changed, 42 insertions(+), 84 deletions(-)

diff --git a/drivers/net/enic/enic_flow.c b/drivers/net/enic/enic_flow.c
index 539b0eb725..0622655b9b 100644
--- a/drivers/net/enic/enic_flow.c
+++ b/drivers/net/enic/enic_flow.c
@@ -1514,56 +1514,35 @@ enic_flow_parse(struct rte_eth_dev *dev,
 	memset(enic_filter, 0, sizeof(*enic_filter));
 	memset(enic_action, 0, sizeof(*enic_action));
 
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				   NULL, "No pattern specified");
+	if (attrs->group) {
+		rte_flow_error_set(error, ENOTSUP,
+				   RTE_FLOW_ERROR_TYPE_ATTR_GROUP,
+				   NULL,
+				   "priority groups are not supported");
 		return -rte_errno;
-	}
-
-	if (!actions) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				   NULL, "No action specified");
+	} else if (attrs->priority) {
+		rte_flow_error_set(error, ENOTSUP,
+				   RTE_FLOW_ERROR_TYPE_ATTR_PRIORITY,
+				   NULL,
+				   "priorities are not supported");
 		return -rte_errno;
-	}
-
-	if (attrs) {
-		if (attrs->group) {
-			rte_flow_error_set(error, ENOTSUP,
-					   RTE_FLOW_ERROR_TYPE_ATTR_GROUP,
-					   NULL,
-					   "priority groups are not supported");
-			return -rte_errno;
-		} else if (attrs->priority) {
-			rte_flow_error_set(error, ENOTSUP,
-					   RTE_FLOW_ERROR_TYPE_ATTR_PRIORITY,
-					   NULL,
-					   "priorities are not supported");
-			return -rte_errno;
-		} else if (attrs->egress) {
-			rte_flow_error_set(error, ENOTSUP,
-					   RTE_FLOW_ERROR_TYPE_ATTR_EGRESS,
-					   NULL,
-					   "egress is not supported");
-			return -rte_errno;
-		} else if (attrs->transfer) {
-			rte_flow_error_set(error, ENOTSUP,
-					   RTE_FLOW_ERROR_TYPE_ATTR_TRANSFER,
-					   NULL,
-					   "transfer is not supported");
-			return -rte_errno;
-		} else if (!attrs->ingress) {
-			rte_flow_error_set(error, ENOTSUP,
-					   RTE_FLOW_ERROR_TYPE_ATTR_INGRESS,
-					   NULL,
-					   "only ingress is supported");
-			return -rte_errno;
-		}
-
-	} else {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL, "No attribute specified");
+	} else if (attrs->egress) {
+		rte_flow_error_set(error, ENOTSUP,
+				   RTE_FLOW_ERROR_TYPE_ATTR_EGRESS,
+				   NULL,
+				   "egress is not supported");
+		return -rte_errno;
+	} else if (attrs->transfer) {
+		rte_flow_error_set(error, ENOTSUP,
+				   RTE_FLOW_ERROR_TYPE_ATTR_TRANSFER,
+				   NULL,
+				   "transfer is not supported");
+		return -rte_errno;
+	} else if (!attrs->ingress) {
+		rte_flow_error_set(error, ENOTSUP,
+				   RTE_FLOW_ERROR_TYPE_ATTR_INGRESS,
+				   NULL,
+				   "only ingress is supported");
 		return -rte_errno;
 	}
 
diff --git a/drivers/net/enic/enic_fm_flow.c b/drivers/net/enic/enic_fm_flow.c
index 4b0a513977..38af93ca20 100644
--- a/drivers/net/enic/enic_fm_flow.c
+++ b/drivers/net/enic/enic_fm_flow.c
@@ -2205,44 +2205,23 @@ enic_fm_flow_parse(struct enic_flowman *fm,
 
 	ENICPMD_FUNC_TRACE();
 	ret = 0;
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				   NULL, "no pattern specified");
+	if (attrs->group != FM_TCAM_RTE_GROUP && attrs->priority) {
+		rte_flow_error_set(error, ENOTSUP,
+				   RTE_FLOW_ERROR_TYPE_ATTR_PRIORITY,
+				   NULL,
+				   "priorities are not supported for non-default (0) groups");
 		return -rte_errno;
-	}
-
-	if (!actions) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				   NULL, "no action specified");
+	} else if (!fm->owner_enic->switchdev_mode && attrs->transfer) {
+		rte_flow_error_set(error, ENOTSUP,
+				   RTE_FLOW_ERROR_TYPE_ATTR_TRANSFER,
+				   NULL,
+				   "transfer is not supported");
 		return -rte_errno;
-	}
-
-	if (attrs) {
-		if (attrs->group != FM_TCAM_RTE_GROUP && attrs->priority) {
-			rte_flow_error_set(error, ENOTSUP,
-					   RTE_FLOW_ERROR_TYPE_ATTR_PRIORITY,
-					   NULL,
-					   "priorities are not supported for non-default (0) groups");
-			return -rte_errno;
-		} else if (!fm->owner_enic->switchdev_mode && attrs->transfer) {
-			rte_flow_error_set(error, ENOTSUP,
-					   RTE_FLOW_ERROR_TYPE_ATTR_TRANSFER,
-					   NULL,
-					   "transfer is not supported");
-			return -rte_errno;
-		} else if (attrs->ingress && attrs->egress) {
-			rte_flow_error_set(error, ENOTSUP,
-					   RTE_FLOW_ERROR_TYPE_ATTR_INGRESS,
-					   NULL,
-					   "bidirectional rules not supported");
-			return -rte_errno;
-		}
-
-	} else {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL, "no attribute specified");
+	} else if (attrs->ingress && attrs->egress) {
+		rte_flow_error_set(error, ENOTSUP,
+				   RTE_FLOW_ERROR_TYPE_ATTR_INGRESS,
+				   NULL,
+				   "bidirectional rules not supported");
 		return -rte_errno;
 	}
 
-- 
2.53.0


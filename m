Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CF3606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nAnIAVPB
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EF42442DD4;
	Fri, 11 Dec 2026 19:30:33 +0100 (CET)
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com
 [209.85.216.46])
 by mails.dpdk.org (Postfix) with ESMTPS id BD62E42D7B
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:30 +0100 (CET)
Received: by mail-pj1-f46.google.com with SMTP id
 98e67ed59e1d1-3b567ae3c66so604813a91.0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013829;
 x=1797618629; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JwZNIZFw4kL+GGAeT6TdZ0D49OqomzbRJQP2oQKWiKY=;
 b=nAnIAVPB1KcXczCecnDj2gp1PgQePeF4NZVYQSsJT2WCRvcOoAzvIMD+P7u0OTSFLr
 Q++y/NJwusS/D297/dV0fYBaAadKyslVl5bfy+JwZ20/r4jMhswRoBJVrf5NATx/4RUM
 35qizKbLGaafZ6cAInw+ArEbVM78ab3t2Tj9iadJY4ixjWU+iKVp/AcziOuWdDOQFRSS
 rzHKQOIXofRuXREFrbAQ5jcAuQR/3GeWBuX2u9hivmWDIWzuD7ejunHob8VO2OpRL9vZ
 NZ3hbu2DHSiKQKwiDj2Z86hFIy3MX+lAdOi9Wa5i1D7b1FBWEBcdqLtADT5qRd8pfOYE
 LCHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013829; x=1797618629;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JwZNIZFw4kL+GGAeT6TdZ0D49OqomzbRJQP2oQKWiKY=;
 b=hPIH0TNURmHt5V4OSUiENqE78qMwDuzlvhzORr5AJxGh4F37caC3bMPwzxRUWZAqK7
 uryZyHV4JMpGvHsSO/Pe8RTE8ufWMocD390dt/rkmrbBqLhRSM3JpD3j0qkt3U0ItWx6
 7jqfoFalSTg5moMlJplcHPMZhxj0BWY+gmcgd7rgqR+zwAcc3w7al88eVXgosXt2RFg2
 jiZqTkTLZuGneVOENPrVJrlKTeWtun5ahCxm8FnY6UM5FfIu9hQL8u/YsEu+K/r4jy/4
 QyNQ7WO3fup0b5eE7WKy85So+lMxJ6Tay/tBfTHZwfVs8hFbsVLupvcwu6EHR+tStAm9
 HGXw==
X-Gm-Message-State: AB4q+uHw1Ea2vXQYNEhx/Po9N2WkVL9VR/bQcdXcab3lAevLqQLj1RCo
 XWW89zKGLsMb3JzAD8NU/wX6GDGqxVwtmh9SdVRj+8WGjMGvWzT/96wRoV4FkdDWJwmzFfkJJFd
 g8mC+HEI=
X-Gm-Gg: AZFdTZemuLOCBEgOXRs1LceqWKyFjEdXUQIrSj8dvqQTewFn5KdGMxtn1DnpTb+r50/
 IYVMGeqh1YKu8/+uyPEjRRxeL9yLHedOjyXliaNr/CxmEvaVU+j7MxA3LKD7otGeuzvWaM6EqpF
 VChM+AsMAtr+Sce2dEkx2CMaLRNZr3txrkOFsxDKtTTzhKmEzM+zPfutzMt683160wlKMYvqUEl
 UkyqK5IptyzpWicKB7xdNubv3nTH0xYqDlPrj0pz7EzW022sFJMf72GIGNIuRAaOzPw/GFS88FH
 T7y6TydgpZQy+hURIMfVnWGLbNE8Vf4U+GtEnfjxfR+6GAlUlDPal7uxNblnQuvgQQ/vWiAm3xS
 m2J8O24Cc60xOiHoFGNaek5O1guiYfu5JGAEDXc9SqaXLoiRGkrhx1gZmOveE5iyNxyZCl2CwB+
 5ZxTIvyyjYBWZR3YkjXd5Etxw0D711hrYGx5YPvVLn6hDak8wfvHFDlwuUV2ya22aK0qARym+el
 h9pqAG+0cvl1i35TXYA3+IVWr2KuoTj7E36VeA27+K9T55J1/rbkWNCLrc2t0OFQX9hWQbWpza4
 F/4ZaqeQvX2q5bemc1V0w4KtUtTf8dzENRjZ8cV9oNQGrW13nD5MBMBlzQz1Dj5DaSXDKRWWftR
 LBHPkVwJyWRxOcCQ=
X-Received: by 2002:a17:90b:4a48:b0:3ac:7116:434a with SMTP id
 98e67ed59e1d1-3b8ba695659mr2973837a91.15.1797013829069; 
 Fri, 11 Dec 2026 10:30:29 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:28 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH 09/19] net/e1000: remove redundant flow argument checks
Date: Fri, 11 Dec 2026 10:28:37 -0800
Message-ID: <20261211183019.955767-10-stephen@networkplumber.org>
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
 drivers/net/intel/e1000/igb_flow.c | 83 ------------------------------
 drivers/net/intel/e1000/igc_flow.c |  3 --
 2 files changed, 86 deletions(-)

diff --git a/drivers/net/intel/e1000/igb_flow.c b/drivers/net/intel/e1000/igb_flow.c
index ca76bf5ae4..50232ff567 100644
--- a/drivers/net/intel/e1000/igb_flow.c
+++ b/drivers/net/intel/e1000/igb_flow.c
@@ -106,26 +106,6 @@ cons_parse_ntuple_filter(const struct rte_flow_attr *attr,
 	const struct rte_flow_item_sctp *sctp_mask;
 	uint32_t index;
 
-	if (!pattern) {
-		rte_flow_error_set(error,
-			EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-			NULL, "NULL pattern.");
-		return -rte_errno;
-	}
-
-	if (!actions) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				   NULL, "NULL action.");
-		return -rte_errno;
-	}
-	if (!attr) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL, "NULL attribute.");
-		return -rte_errno;
-	}
-
 	/* parse pattern */
 	index = 0;
 
@@ -499,27 +479,6 @@ cons_parse_ethertype_filter(const struct rte_flow_attr *attr,
 	const struct rte_flow_action_queue *act_q;
 	uint32_t index;
 
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				NULL, "NULL pattern.");
-		return -rte_errno;
-	}
-
-	if (!actions) {
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				NULL, "NULL action.");
-		return -rte_errno;
-	}
-
-	if (!attr) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL, "NULL attribute.");
-		return -rte_errno;
-	}
-
 	/* Parse pattern */
 	index = 0;
 
@@ -769,27 +728,6 @@ cons_parse_syn_filter(const struct rte_flow_attr *attr,
 	const struct rte_flow_action_queue *act_q;
 	uint32_t index;
 
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				NULL, "NULL pattern.");
-		return -rte_errno;
-	}
-
-	if (!actions) {
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				NULL, "NULL action.");
-		return -rte_errno;
-	}
-
-	if (!attr) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL, "NULL attribute.");
-		return -rte_errno;
-	}
-
 	/* parse pattern */
 	index = 0;
 
@@ -1055,27 +993,6 @@ cons_parse_flex_filter(const struct rte_flow_attr *attr,
 	int32_t relative[IGB_FLEX_RAW_NUM] = {0};
 	int32_t	raw_offset[IGB_FLEX_RAW_NUM] = {0};
 
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				NULL, "NULL pattern.");
-		return -rte_errno;
-	}
-
-	if (!actions) {
-		rte_flow_error_set(error, EINVAL,
-				RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				NULL, "NULL action.");
-		return -rte_errno;
-	}
-
-	if (!attr) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL, "NULL attribute.");
-		return -rte_errno;
-	}
-
 	/* parse pattern */
 	index = 0;
 
diff --git a/drivers/net/intel/e1000/igc_flow.c b/drivers/net/intel/e1000/igc_flow.c
index b947cf8b08..73f500a3d1 100644
--- a/drivers/net/intel/e1000/igc_flow.c
+++ b/drivers/net/intel/e1000/igc_flow.c
@@ -68,9 +68,6 @@ static int
 igc_parse_attribute(const struct rte_flow_attr *attr,
 	struct igc_all_filter *filter, struct rte_flow_error *error)
 {
-	if (!attr)
-		return 0;
-
 	if (attr->group)
 		return rte_flow_error_set(error, EINVAL,
 				RTE_FLOW_ERROR_TYPE_ATTR_GROUP, attr,
-- 
2.53.0


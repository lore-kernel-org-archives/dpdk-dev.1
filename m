Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34368606A323
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YSmffXGc
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 75F2E406A7;
	Thu, 17 Dec 2026 21:29:01 +0100 (CET)
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com
 [IPv6:2607:f8b0:4864:20::430])
 by mails.dpdk.org (Postfix) with ESMTPS id 16A2A40685
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:28:57 +0100 (CET)
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8b612fd74e1so512512b3a.0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539335;
 x=1798144135; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0JZg24SUne4LCwb9HekVvRPMQ7myXPjQck6iPvrW1Yk=;
 b=YSmffXGcpHeMfj576KEECJWShpOx6xjG5yoTqv0WBaevto/9RWDvxsLSpe2CzIIRsx
 NvJ7plNpVAO+d68yq9kYB/GM1cB7KR62xpghjlqVSx8bQu28nz5HtwosrnRpwaX6PQ6A
 wQRPJY9Q7YDe0jVXM2e77jRRKE3/0S3HwKJ64TxOCRzpteL2fNIeh/s3QWDB6xbXczmf
 PBx6fRVmGH+8ZZGvgiV+RnxqRCQF+p0vF+9Ikw0x6wF+FA7aDi1XekaqU2WQLI0o/k68
 HJDFm18hutT3weVbAo+IaRNjCzye7hRHOrh1Dc8IhUeAA9JcAzJEO74IUDCaifz5NyZ3
 +exg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539335; x=1798144135;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0JZg24SUne4LCwb9HekVvRPMQ7myXPjQck6iPvrW1Yk=;
 b=tAtiEawwCCzNCeIYLZoWklJA5zT16WwiON9NRPqxy7VbsefHlVh2m4JSHvFE8LN2jh
 1AcI/xLVn48H8n7O47uE+9Ssnxt4O56nR1mw6uoJqycwmWxMDnJ9GbgoUGUaGC3Lm//w
 JTe5BRf00chkecsGq4k/8JyV41OI1SgVFcb+k0F7lIxsgGEoYc/tsuRiYM5GX+vTAMHW
 oFHKfYl1ygz7epKiU6dnAYiSxJXoNKias5QKMQc5mAVLN4k6PicYYLfbyYK4+lEGI0vz
 D81nsNGMYAx+xyykHQzR2aXklWf9TOisHy5kP/BSidzrFQVnitIm7AfU6YdLZtsJCtVQ
 oEXw==
X-Gm-Message-State: AB4q+uFDSOnYGHGLOv8hx1HVR+nIoo94nTfv+L+3QVnK7Rni9bcAmQgz
 w6hDfyTK6rfYv2G0ngzxxDgVAjNdveLw+NSOpmqE6o+ndUUqZGwVvUVgXwclFK3AzuQ2vMDFIDe
 ZRz5GM/s=
X-Gm-Gg: AZFdTZf5QDec3vMfi6eND0xlPZ3xAQ9TSq6PKb3PRjCYrn8t5uxY4XsKyt+dPqhy7RV
 8N79xRpPZDw2PsEBcSEupc74U0gwx/ofk+XGxktFpPXj728wHor/NvB4kBEkxb9fewPrWRZo2jq
 mI+uMoym8p6Jb2SYIXOXB+ffpw4rt+Zd45c+COVaXFDEjoDdwXeOaBKYMZABOHgAC4URm+7OhqT
 J+0tKc7OU4xv1Ns2NAKtnD0CJWkKBdWQxtj6Ojf8978f9/wk6hSXOQT0MQa64jiEP3RjYh07Ovj
 /s1AKGcIinKX6IvgNRS5qGpm7jYxgrCAMVm4XRSaQPxeRMrKJfBYv3VojNgdPLo1OocfG0fZX32
 9net9Nffft8HyepZdcsVKbgWUuSg1xQX0Kr0c9ep8P20DwZKKGTQzCq8nfH2KXsJV7k16R7s7Nt
 m8ACx/uE1D3pmcGfRd56XqjZANoMtRlpr5GqXn6zHBTPKrPh+LLPuWntEnBBYXjisXso7GIu9Jz
 XJZrPVbd+QgOod+81D7GNa4eSKlXJdTeVtr+IBvB79ED4xbHpGTpQNJTI9UMQCigfWCCFzFknLM
 pHn9Y2dGBuk06F8hrD4/X0Od+DnwMKi6KC7D5sIcpJuDC6v+02IAUT3811/rZmjBkgcpKCqUkYw
 j6OGQYUfuk7/a3g==
X-Received: by 2002:a05:6a00:4189:b0:8e0:a101:9fe5 with SMTP id
 d2e1a72fcca58-8f2106385ccmr2151022b3a.14.1797539335581; 
 Thu, 17 Dec 2026 12:28:55 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.28.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:28:55 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 John Daley <johndale@cisco.com>, Hyong Youb Kim <hyonkim@cisco.com>
Subject: [PATCH v2 09/22] net/enic: remove redundant flow argument checks
Date: Thu, 17 Dec 2026 12:27:21 -0800
Message-ID: <20261217202845.1535754-10-stephen@networkplumber.org>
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


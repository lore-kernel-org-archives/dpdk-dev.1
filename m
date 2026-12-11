Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B2C606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QM6Fb5gh
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 24A3342DD1;
	Fri, 11 Dec 2026 19:30:33 +0100 (CET)
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com
 [209.85.216.41])
 by mails.dpdk.org (Postfix) with ESMTPS id 2733842D7A
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:30 +0100 (CET)
Received: by mail-pj1-f41.google.com with SMTP id
 98e67ed59e1d1-3b54096b2d0so841215a91.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013829;
 x=1797618629; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ItzFFZrU9s4H6HX74PZF4OUgFeQmz+gPKkXRbSnyqeg=;
 b=QM6Fb5ghZBfnr/Ga0zxajdKAZGgC8Y4+a1wfvsc0Bh/9X7lFdwK7MxSg+c6Ayrff4Z
 +Lgn+wPFMLP+PZlLhDzFVZlG8KYyoMB8Uho3tmpr5aR0ytDOD3BVoefwpdyKXm+qTZeN
 p7VTh78vxwvrhMuXQezjYJAxRfA1ynouF6ZqpjcOvSVaOh/uBuyajU6nec1H+boybgh4
 G/sy0hD3zRSUi3avSQunqa+u8Prhfkn4s4C/iwhcfWLsbLXjA8Llq9wv6Kk3Vx5iAH+v
 sV422y9iK2V7UAICOQfaHFMcKsnDeO4ZpoWHIPFtKYDHPD9vupOjQiu+5gUBhp+tthjt
 rDyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013829; x=1797618629;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ItzFFZrU9s4H6HX74PZF4OUgFeQmz+gPKkXRbSnyqeg=;
 b=d0c3EixZVUWaIlep2FwAAmbyoldru7CU6ZYUcHAbiKxHZit21bEhcVc4tNnNdaghsi
 a1HE9cgocNRIZVmeiUCulW+ybPyXExU/g6Jp4azNfyGErIQqL4ITp7fcBgEDgXXShFdP
 G/mE5SYqK8LICQj/1qSym3f8T++TVRvWfLj2iYlMfTsA8M5wD+N+PgZSbl2cDUn/prBz
 jU6I0Vtv7me/vy2v3iZ9KjEPelomS3AT6PCx0EsKa//LsyFWoigGqLKrEDEk5Cua5+MI
 k4F1EIS3QpSXdnDNPZqcQY+QDuEuf3WCdK6oZuBep7tiuVwRyCFRGVtQRY4MINHdjxV8
 NKMQ==
X-Gm-Message-State: AB4q+uEwMi66NOBPGz4IfrwG1owbp4ap7fYoQeJHEUvJBfaNeBz0/MkS
 h59iH2sANy7gY+5wkxU8XplpkCURMtbZnvOzhIHWscG0zgN1SpgYJlpK1JnZnmgZIBTykXI8nJ2
 hfR/WyaA=
X-Gm-Gg: AZFdTZeIjpj+QcMN1n2yzqGiqOwCHkdX5nVS1ox7zU2G46bJSLxdvkTxzcN9yH+dUOA
 WUMHlGSp7hccF5MGluDQEoVMhj/iscbm1kUpcrLyawMcsqOIUYNnnKKFN50MG5rvwRdb/NlLIBX
 IscKr6/wVKLrWQeUE9/tFXgV3sWB/Zs+EuQv6MzdCHHhVBDmsMIM/tDXJASV05GoZU9Gc0hpuX/
 JKSKB5XWaO/6jsptEl2hlmU1tldWVO1w+emYxa3qmjRjgcSJuBOxMxjPjMW5X1Q9lE7iLouFIxP
 g/GhgbfbreMGMtYyFyHQog1u2hve1Ck5phCQepp2S8zg3JG33NMud43pBZC0hRy1b87sMHitE6M
 +Hubh6FuFDDcjspJcFIJAJPYCXmnDIdBUj8YyAL2yLx2+pQLgD7dinlxBv8slqn3wLl2GohdC7Q
 4L15JBpGd5ER1SSWA4BvGG6L/r21UkJ4mbs1ltIjt2NUPkVXmPZkMrPPz/T4OGhT3QfQPha/y/W
 svNvxF5z1H29SCwpVuTIXEm8eSnlP5TUKA0LHHHeBODg6Zhk62yvPCmbeaxvDvt8wv1Gv6N0UGC
 tBBFsLKQ6kbDhZL4EEXYDcn1wbYDmXwvASIwGPtM3L2Or8bsVWMW62mv5BX3ArMDxfGf
X-Received: by 2002:a17:90a:120f:b0:3b7:e5d1:a174 with SMTP id
 98e67ed59e1d1-3b8ba6956cbmr2276415a91.22.1797013828329; 
 Fri, 11 Dec 2026 10:30:28 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:28 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang <zaiyuwang@trustnetic.com>
Subject: [PATCH 08/19] net/txgbe: remove redundant flow argument checks
Date: Fri, 11 Dec 2026 10:28:36 -0800
Message-ID: <20261211183019.955767-9-stephen@networkplumber.org>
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
 drivers/net/txgbe/txgbe_flow.c | 126 ---------------------------------
 1 file changed, 126 deletions(-)

diff --git a/drivers/net/txgbe/txgbe_flow.c b/drivers/net/txgbe/txgbe_flow.c
index 39d94eb1ea..aeb2feace0 100644
--- a/drivers/net/txgbe/txgbe_flow.c
+++ b/drivers/net/txgbe/txgbe_flow.c
@@ -113,26 +113,6 @@ cons_parse_ntuple_filter(const struct rte_flow_attr *attr,
 	struct rte_flow_item_eth eth_null;
 	struct rte_flow_item_vlan vlan_null;
 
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
 	memset(&eth_null, 0, sizeof(struct rte_flow_item_eth));
 	memset(&vlan_null, 0, sizeof(struct rte_flow_item_vlan));
 
@@ -613,27 +593,6 @@ cons_parse_ethertype_filter(const struct rte_flow_attr *attr,
 	const struct rte_flow_item_eth *eth_mask;
 	const struct rte_flow_action_queue *act_q;
 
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
 	item = next_no_void_pattern(pattern, NULL);
 	/* The first non-void item should be MAC. */
 	if (item->type != RTE_FLOW_ITEM_TYPE_ETH) {
@@ -865,28 +824,6 @@ cons_parse_syn_filter(const struct rte_flow_attr *attr,
 	const struct rte_flow_item_tcp *tcp_mask;
 	const struct rte_flow_action_queue *act_q;
 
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
-
 	/* the first not void item should be MAC or IPv4 or IPv6 or TCP */
 	item = next_no_void_pattern(pattern, NULL);
 	if (item->type != RTE_FLOW_ITEM_TYPE_ETH &&
@@ -1128,27 +1065,6 @@ cons_parse_l2_tn_filter(struct rte_eth_dev *dev,
 	const struct rte_flow_action_vf *act_vf;
 	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
 
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL,
-			RTE_FLOW_ERROR_TYPE_ITEM_NUM,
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
-
-	if (!attr) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL, "NULL attribute.");
-		return -rte_errno;
-	}
-
 	/* The first not void item should be e-tag. */
 	item = next_no_void_pattern(pattern, NULL);
 	if (item->type != RTE_FLOW_ITEM_TYPE_E_TAG) {
@@ -1551,27 +1467,6 @@ txgbe_parse_fdir_filter_normal(struct rte_eth_dev *dev __rte_unused,
 	const struct rte_flow_item_raw *raw_spec;
 	uint8_t j;
 
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL,
-			RTE_FLOW_ERROR_TYPE_ITEM_NUM,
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
-
-	if (!attr) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL, "NULL attribute.");
-		return -rte_errno;
-	}
-
 	/**
 	 * Some fields may not be provided. Set spec to 0 and mask to default
 	 * value. So, we need not do anything for the not provided fields later.
@@ -2186,27 +2081,6 @@ txgbe_parse_fdir_filter_tunnel(const struct rte_flow_attr *attr,
 	u8 ptid = 0;
 	uint32_t j;
 
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL,
-			RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				   NULL, "NULL pattern.");
-		return -rte_errno;
-	}
-
-	if (!actions) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				   NULL, "NULL action.");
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
 	/**
 	 * Some fields may not be provided. Set spec to 0 and mask to default
 	 * value. So, we need not do anything for the not provided fields later.
-- 
2.53.0


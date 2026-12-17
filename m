Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602DC606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ouNkSbps
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E145640A87;
	Thu, 17 Dec 2026 21:29:05 +0100 (CET)
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com
 [IPv6:2607:f8b0:4864:20::436])
 by mails.dpdk.org (Postfix) with ESMTPS id 6013A402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:28:59 +0100 (CET)
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8dfe501002eso772367b3a.0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539338;
 x=1798144138; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JwZNIZFw4kL+GGAeT6TdZ0D49OqomzbRJQP2oQKWiKY=;
 b=ouNkSbpsFxKxLShrZSWloffCoElbJWWxyApqgGj6refHOH9cHViPFoHgsujDXnrjXE
 LoHZX2/dFqaCIBECm6dBYBh4r8M0/SIHsh12nVVggRK7gXBmhuLHP88JcPxuZaPwSvt2
 o9sEXlB9nHNSjCChjnvshitKnIigwAR8PCv50KJUgpfxdSPbR5sBFJOKICMPabfTIza3
 AndfjbjDO1NbISEM3s1uygMXceH66bhec+DlXrfksZYj8mm49r7waf+548ZQSqQgRSa0
 bArLCNOy4AhL0f6smhMeCm7yRLxAWRH7+UBhoE2NWnO5wvNyISSg9TdjwQkt0843VBfK
 9mQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539338; x=1798144138;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JwZNIZFw4kL+GGAeT6TdZ0D49OqomzbRJQP2oQKWiKY=;
 b=GQQ0xVj3uJu2Tr4uOyvQfLQgBfL3l9+aNWu1trP7Auj+nU0O+Z79vcLr6mPyDusEJJ
 SV5j79yL2f0oilAXUo5Bf4lATrA2iXvMZgq4xZ4KPiBjZWTVnaVK1xojoVDWmCaK8uT0
 QAelfpYgTFGcdbSd+mEHHRszpyemY6n3IsdcqpYNWCH017K9Ewbr1baY1UybS+7njrYN
 Y2Ki1u4G6SAvvacwlVz4XI4xFiveoD4QcghpcEh6Q/glFWOSAp6YczoGx36sDryjar7K
 qx6WHmOFFf79/4h86aThI31ZuH8Siy1LWrj4Pn5HBFpxmGtOCKPH4ibxGLp8hFVzeY4q
 MSfQ==
X-Gm-Message-State: AB4q+uHzcqCY2jxFYdsaiYAnVz8FglGZ3IQLU+NyjILRAbk3W5P6u2f7
 2lrHQtCZ1j01eoVhCXnavWvnEFypdSOuKrx9O5ypYeVD02PXfEgkEwyutqEDGOosq+wXB8XPWaT
 Z2ZsyXz8=
X-Gm-Gg: AZFdTZdniih7asaqpkabvv/rs0T+Ecllr2N1T5TcqQ4AgQ/E4VzX9ef1itz5jC1jcLp
 m+JrTDKx9lApn3C93b2Mh+9sGYc5MvvwRsFeP+VTiWkO9vr+iUf+dHrBfpdCUO23SONnqG0ptcC
 Zzq6SXLWq6HUu6nVawxhGoqz0Pz7bHQ/FXsPCLCkztvJ2CeESRzKLsqm38EuYyfclHTInp9lQPv
 8NoC9zoVCIq4zaZ7pRGIBOlhTURebXcTsdr7cH8zGHQVIwVxfUmMQmxuR9Bf31IboHuyHVr13uc
 b8dD1AJ/WfnnafU2PNLTovZOiYSE1hekHoE5MZhyhFgO2UrlvDNFxMYjJx0k417Lqo4cT/0wT0A
 k1+io6OAdktXPiffD71u3rKFmQLUJC9Qb/NvMEAf6pd2Zx72IRzvFsDwOBYrHULyKHSATwfNFfY
 N340lTwmlS64h0PHwzDY23xwx3fUZmgxUPE/U5GtLJSsjwcHn07ff8/rS+3Tu49oQaxf3K5Cj9M
 mGmIViV2yQXcPAXyN0YDBaL1TqjUrY8Tru6mf2C7C2Mf+12UHHsTr1gy0savPtf+6znCAdaAzRz
 WJphcEUNllcT/Y4y18IMTcmCKesWTIuSgki76sloqJdgV0CpdITUi6f/42BsoCCOzs1sHBJIpdn
 L5KObNLenwWCkMw==
X-Received: by 2002:a05:6a00:1a8f:b0:89e:a661:ef5e with SMTP id
 d2e1a72fcca58-8f212a9dd10mr2485218b3a.55.1797539337870; 
 Thu, 17 Dec 2026 12:28:57 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.28.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:28:57 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 12/22] net/e1000: remove redundant flow argument checks
Date: Thu, 17 Dec 2026 12:27:24 -0800
Message-ID: <20261217202845.1535754-13-stephen@networkplumber.org>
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


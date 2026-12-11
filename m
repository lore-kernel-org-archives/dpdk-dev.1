Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21308606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jQk1zll8
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9488042E48;
	Fri, 11 Dec 2026 19:30:39 +0100 (CET)
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com
 [209.85.215.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 25EEF42DE9
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:35 +0100 (CET)
Received: by mail-pg1-f181.google.com with SMTP id
 41be03b00d2f7-cc4aa18f9afso663865a12.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013833;
 x=1797618633; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WemqjAAVrPC3Vkx16DC7BAGfyv63bg8939ci8n/SxNM=;
 b=jQk1zll8oWFF0DeSh5MYUwE5bf1dU2Z6xW8PNGPXOQwu4wb1hflM+1H0HMQD1di/yY
 PcJinKH6EWFqClT5E9xNn5EpFBAJ922u0WmZaJ+5ivopVN8qKb7WXXVy28TIzMOQyFEq
 8DJE17FAZbB7og92LGGCoYaf8l2hPiGZBlP0ohSdBl12Yh1sgyEUG/lg6Scwezrslg2R
 4Ywm8jRDXilNxWy9SQOZHm6Cn7HheYvKDbcuMp3pX5N/Uf+MK8ad8WdKYejzYrMJunKg
 r7mMCr5NCz+/mQZ7DGty/cgmFmHwG7ehavDxqAsYKWvtGydPbuQMuo0q08N4ADtdW9uS
 WmfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013833; x=1797618633;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WemqjAAVrPC3Vkx16DC7BAGfyv63bg8939ci8n/SxNM=;
 b=sJlmplhSlIWjmWLWW7wZ1s9jL7fKNeXchn5RLfq4UszC9L8adARDRr6+H03wXT0vco
 vm/ds3yI5T9u/s84/1Ubx7BDJBiNwJBwF8ejRXkJsBSV5GQAm4DF0qf+MZsNO0a4H+O5
 NkH5zgg1sG3EiTVRTb/vl9X625GRYCybz5iiHexsGfOLwsb5cB+d5LTlL/f/CW7g/5jG
 Qu32jKZQT5mQGd/QVAbDQ7EY5vrPe0QCr/47uEzojVZCnLMlP2TQudaP31/ib6LFgYHN
 pDl4GdGl0GBfKiFO31jBUL3Nc8sjTUq2qwcUCqpju6CWDf20TwCn0mcazaUJBDoqGPGz
 u7ZQ==
X-Gm-Message-State: AB4q+uHnHmNry3cTttHirIFyvS0REjwMF92Ms9KLAvhiJQCrpJKhcgSS
 ThoW8CZ+fGV8kojgWoaFd4bURu0ctTDSAfG7vUxj9ek7yP4IC+xoy9HDfSSMov16PIg/IylWMZn
 6wYWlhjI=
X-Gm-Gg: AZFdTZfQ+fobHEoLw+zF4x+I1P4hIHB/zLKvenw4UnCv7cv+SQzJHy+Vwd4ieI7i6rk
 mAUVRiNOQH/9GxMTjXltPfqGwvun613jjCyg8YQgPM/WZPHjGpJUcO8hb6qEfTMnSgqCOivqz2V
 WGF3552K8Gt2MLZqoM07Qo4zmUhlXS9EJ8p7UMPimAWwUyiHGokb1onnuLXAVFHx1GGyCZQemVe
 jb2lFmEdO37w54qpLcr1OS0kJBwpYX60rzgDKiHKKQIcIGqy/Pr6Kl7x0u67ry/2HOduhgIAhRt
 JRCOO9qKjw1Gv1YXnAXx1MeU/Kpn0bf10VGEWL29BIogsFZ10ATMlXZ4ZekCuaD7S00qWeTySlY
 ExyN1Rq8joFdMWUPsEtuzRufJ4PDMGU7AUPblchGdO6uYuSlVFmAmDcbZnyvVXVIwewZcKTyHbr
 9sCVqigYFD01e3zhPo33hXIT7bWk1Mp6R7/Z8/Y6Y7FDd028Y4clqzxSVR/ky5sFVqPJQFnLkxr
 Y+VRBtEnUMgeaWK+iyUnHG1S48H9VjA1wUF1IAzA+YfM6mJRjRlGIfHkLdRAvIsH7JTSJbYNfJf
 6HRpSX+TYpM/ZihKcC35QYl+dze3xvoa6EKKm9vR68NVqHicwWurnrEtXDDCNIngKAyJ
X-Received: by 2002:a17:90b:1a8c:b0:3b4:1926:9e96 with SMTP id
 98e67ed59e1d1-3b8ba81b7f4mr3119131a91.35.1797013833382; 
 Fri, 11 Dec 2026 10:30:33 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:32 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Xiaoyun Wang <cloud.wangxiaoyun@huawei.com>
Subject: [PATCH 14/19] net/hinic: remove redundant flow argument checks
Date: Fri, 11 Dec 2026 10:28:42 -0800
Message-ID: <20261211183019.955767-15-stephen@networkplumber.org>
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
 drivers/net/hinic/hinic_pmd_flow.c | 42 ------------------------------
 1 file changed, 42 deletions(-)

diff --git a/drivers/net/hinic/hinic_pmd_flow.c b/drivers/net/hinic/hinic_pmd_flow.c
index 6b1ca6ff88..2e23527b56 100644
--- a/drivers/net/hinic/hinic_pmd_flow.c
+++ b/drivers/net/hinic/hinic_pmd_flow.c
@@ -175,33 +175,6 @@ static int hinic_check_ethertype_attr_ele(const struct rte_flow_attr *attr,
 	return 0;
 }
 
-static int hinic_check_filter_arg(const struct rte_flow_attr *attr,
-				const struct rte_flow_item *pattern,
-				const struct rte_flow_action *actions,
-				struct rte_flow_error *error)
-{
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_NUM,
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
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL, "NULL attribute.");
-		return -rte_errno;
-	}
-
-	return 0;
-}
-
 static int hinic_check_ethertype_first_item(const struct rte_flow_item *item,
 					struct rte_flow_error *error)
 {
@@ -295,9 +268,6 @@ static int cons_parse_ethertype_filter(const struct rte_flow_attr *attr,
 	const struct rte_flow_item_eth *eth_mask;
 	const struct rte_flow_action_queue *act_q = NULL;
 
-	if (hinic_check_filter_arg(attr, pattern, actions, error))
-		return -rte_errno;
-
 	item = next_no_void_pattern(pattern, NULL);
 	if (hinic_check_ethertype_first_item(item, error))
 		return -rte_errno;
@@ -748,9 +718,6 @@ static int cons_parse_ntuple_filter(const struct rte_flow_attr *attr,
 {
 	const struct rte_flow_item *item = NULL;
 
-	if (hinic_check_filter_arg(attr, pattern, actions, error))
-		return -rte_errno;
-
 	if (hinic_check_ntuple_item_ele(item, pattern, filter, error))
 		return -rte_errno;
 
@@ -1482,9 +1449,6 @@ hinic_parse_fdir_filter_normal(const struct rte_flow_attr *attr,
 {
 	const struct rte_flow_item *item = NULL;
 
-	if (hinic_check_filter_arg(attr, pattern, actions, error))
-		return -rte_errno;
-
 	if (hinic_check_normal_item_ele(item, pattern, rule, error))
 		return -rte_errno;
 
@@ -1529,9 +1493,6 @@ hinic_parse_fdir_filter_tcam_normal(const struct rte_flow_attr *attr,
 {
 	const struct rte_flow_item *item = NULL;
 
-	if (hinic_check_filter_arg(attr, pattern, actions, error))
-		return -rte_errno;
-
 	if (hinic_check_tcam_normal_item_ele(item, pattern, rule, error))
 		return -rte_errno;
 
@@ -1582,9 +1543,6 @@ hinic_parse_fdir_filter_tacm_tunnel(const struct rte_flow_attr *attr,
 {
 	const struct rte_flow_item *item = NULL;
 
-	if (hinic_check_filter_arg(attr, pattern, actions, error))
-		return -rte_errno;
-
 	if (hinic_check_tcam_tunnel_item_ele(item, pattern, rule, error))
 		return -rte_errno;
 
-- 
2.53.0


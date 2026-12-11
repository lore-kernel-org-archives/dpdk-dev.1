Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94BA606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WJ95L9Bl
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DF83542D97;
	Fri, 11 Dec 2026 19:30:37 +0100 (CET)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by mails.dpdk.org (Postfix) with ESMTPS id 0A64942DCB
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:33 +0100 (CET)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8e8f515955eso357167b3a.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013831;
 x=1797618631; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O96tgR7Tciy9elBMRqz6JrXXB38Q3zrracpyco6WV44=;
 b=WJ95L9BlmSvCbIy+adHAn00pa/FfZUAPojMch4v/YYSx+8AyXu/xnQipZUkYAGCzpX
 QLahgnMpIkasPDDVc22/5i7aidfIq2QnAe/mmAkwxJtkdp5orEYyJOuwzeOd+ARPa0Hh
 vDF42uZPa84MhVeIX4r/OhP/UR9fOTFCH6pNyMpD2RPSx+0MR9Voe2trq6TDtc+l2zyo
 mYBF/R9Y0Z+6IYOWG1faQUhV+a6CV4yZnl58cHGqYPzUQlmq3zSGsdLp8p+9UnSakD1Y
 lbMAOYoVkufjYdaEk9JlAYDRRfYwqmSQwNMvo2LgbbY3lPtNFRHRqzVqvG2jN4iEHoUO
 BWeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013831; x=1797618631;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=O96tgR7Tciy9elBMRqz6JrXXB38Q3zrracpyco6WV44=;
 b=T7vrDDaSjbzqlY+cyguk6AWptaOX2tDRLhxLHem8R1CDgyLXzS7mzd/p3DZDS8zC6u
 gxsPVhEqvKIe+NRBja1nadUwQkTzRa9zM+Nh9nFyQrE7UuCaIIS38EUeFvBo4x16plzY
 PmxPimkLlz+5NX2coj7bEBUzKzfxTbX8czzZL10SgvODuCDZm9zaEAtZiRDgigvNhTqE
 O0eTlCwBfIKnwcZUdpInbSNd6e14oMWECsmeC3DGdRY6upk68fr768Z3+WAxsglkP9U2
 CvfVkorRbnA23FR0Zbj3s5si+cnBQhpXFc8O5lkq6SLpXCD+TmdGQZ4LT/P8z6BWzSPj
 AsPg==
X-Gm-Message-State: AB4q+uHUwJM+3tWdqNHakUansbVVVMkfEhHCZUO/KuhzMTFP7KAPsIEW
 pN6ybrj0FMUigAzNDcIyEFoo/AlnzXjGegkU53TwLhZt7UJkBjPv4vQj4cCI9HQFqITuqHKbQxZ
 RBQdhW14=
X-Gm-Gg: AZFdTZdjrPWoOSdOf/rSesKGRMt57O/alRsrDjkOarK0//Z0TE7j5C5jlhgg0BqiBEk
 ROzmgeL8gctWN7OVBj8T2r+iUXWCyl3NZXVt8F4dRU4uch2aNAhj4ec/unrB5loi3LDkZ6zCltk
 ZLwCU6AnXiIpD93g7RcowbKdl6TYrDrYSVQvUM/O5sspZODQyY/h2e19OavgdUt+Ch8PFcZLW/w
 aUjqGceYbi68GgKezzv73QCXZ6bHtu7eXDx++18NLco5gfIqLIgTCVu3kCT7Hsr+l2l+iFCxrgI
 9Ic0gjAZ5eRFx4jntXI8dNx4/wrPjF097Alj1wtvX6/EMJOM1TK/dTNcdNFOjnrZd+gbkOZWKTW
 XSljx+QYOJefEUgDRuRfu9+wpjy4s+zEP3ukk+SFlDWhWxSa2HKZHHHm/M1K5mtmHilCu1AGgCq
 JX8KFhi3XCIaWIJTpTf/gurETtp7QB2/zm2QCaMeU9W7c4a+xVMSH3zHCMZVgsDuVMnbCwc4Wro
 ssQ0RFsvT8irV2BA+empXC56geZP9iQfZ3HWArHFEQzsXMqowOyos+9/ZHayWszQAYDb+JLMUdb
 oIBtAdbr6j8zK7Tlwi8sritW7uH8S7IBc2sYdB6+PVne4ed63GL1xizo0qL2ZtTWv3pQ
X-Received: by 2002:a17:90a:d003:b0:3b3:fe22:2739 with SMTP id
 98e67ed59e1d1-3b8ba89178bmr2484284a91.54.1797013831389; 
 Fri, 11 Dec 2026 10:30:31 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:31 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Devendra Singh Rawat <dsinghrawat@marvell.com>,
 Alok Prasad <palok@marvell.com>
Subject: [PATCH 12/19] net/qede: remove redundant flow argument checks
Date: Fri, 11 Dec 2026 10:28:40 -0800
Message-ID: <20261211183019.955767-13-stephen@networkplumber.org>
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
 drivers/net/qede/qede_filter.c | 21 ---------------------
 1 file changed, 21 deletions(-)

diff --git a/drivers/net/qede/qede_filter.c b/drivers/net/qede/qede_filter.c
index cecb58c997..27eab54f94 100644
--- a/drivers/net/qede/qede_filter.c
+++ b/drivers/net/qede/qede_filter.c
@@ -684,13 +684,6 @@ qede_flow_validate_attr(__rte_unused struct rte_eth_dev *dev,
 			const struct rte_flow_attr *attr,
 			struct rte_flow_error *error)
 {
-	if (attr == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ATTR, NULL,
-				   "NULL attribute");
-		return -rte_errno;
-	}
-
 	if (attr->group != 0) {
 		rte_flow_error_set(error, ENOTSUP,
 				   RTE_FLOW_ERROR_TYPE_ATTR_GROUP, attr,
@@ -737,13 +730,6 @@ qede_flow_parse_pattern(__rte_unused struct rte_eth_dev *dev,
 {
 	bool l3 = false, l4 = false;
 
-	if (pattern == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ITEM_NUM, NULL,
-				   "NULL pattern");
-		return -rte_errno;
-	}
-
 	for (; pattern->type != RTE_FLOW_ITEM_TYPE_END; pattern++) {
 		if (!pattern->spec) {
 			rte_flow_error_set(error, EINVAL,
@@ -864,13 +850,6 @@ qede_flow_parse_actions(struct rte_eth_dev *dev,
 {
 	const struct rte_flow_action_queue *queue;
 
-	if (actions == NULL) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
-				   "NULL actions");
-		return -rte_errno;
-	}
-
 	for (; actions->type != RTE_FLOW_ACTION_TYPE_END; actions++) {
 		switch (actions->type) {
 		case RTE_FLOW_ACTION_TYPE_QUEUE:
-- 
2.53.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B8E606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BxO4WbPl
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 873284061F;
	Thu, 17 Dec 2026 21:28:51 +0100 (CET)
Received: from mail-pf1-x42f.google.com (mail-pf1-x42f.google.com
 [IPv6:2607:f8b0:4864:20::42f])
 by mails.dpdk.org (Postfix) with ESMTPS id 12C92402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:28:50 +0100 (CET)
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so839049b3a.2
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539328;
 x=1798144128; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y5Z1hZlNXGmUJ5Dce3S5wwtjPHN3NQTeXjzi5UTwdhs=;
 b=BxO4WbPlwzF4xEmQbYOfM1Jv/17p9B6rbYy220Z+QUlH6jA73SjLNMEVIAWhtO7rpG
 4PtUtP8rbHl5Q6WNnL1uWyxEWJRjDDSADX5wR4TBOKjgnf76ZCx/sXH22ZIIHIeSid7/
 OQhoVeKHseYu5icoyGeCSl8x5Pt453uhBKKjHvbkw9vN+ROZePHBFta6dWjpL2FtTi9x
 q/pLQAYFUkAVxxNYJZIBBghU+XsnIOsSo5ko0YUrd9LlFj10iT5YERcEBcWxnUIcbKbX
 68pYJ0pPX9C+Kl+BLl6/zQ/LgQPV+mnMUmxrFOK8f4jTemFTLRsDW+10v98Yzk4lf7TV
 9Q5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539328; x=1798144128;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=y5Z1hZlNXGmUJ5Dce3S5wwtjPHN3NQTeXjzi5UTwdhs=;
 b=oEbuOcE5Rh9S2Jq+0/Fok2AVNvBcg3vJCm1AlWfOjysLrbBBpdLFGTCnoJ6cjfZpqR
 sX1TLOiiYVXCWXlto8jCyQ8zQZD4k9bPSL7aVRP8hK47kBxjZ7gOBRK2lBn97hoY9Sdy
 9U7+jPCtuIimprqJYyu4SfYqHa0MAoFw+xQtSbyQBMAchH9qNkltMjsfTP3BjFdOb+SV
 W1f+2uckVCAZo7U4esrvnGOtfyoJKQfLqWsf8okKPHlXE0EgFHKeZp3ox62wiXnVZY8w
 Qbir4HFfRjgSxH9hbGTL6OiuhDJ3tPCGYCI5RzOZLfEZdyBayF8t9Ywz3V3wOxYwl0TA
 RAbA==
X-Gm-Message-State: AB4q+uF6h5ZgQbruOvAHiVq8gL4qbF/luzOQUKPpFHQJuFVqzX8H+5SO
 rU8UkAxmtaSkBmBBBXlzwkK+1meOKOmhaaXmf+uHzTaxY3y5wf0K4yFfIckyZrx3Yp3P73vfk/z
 m5VXn8a8=
X-Gm-Gg: AZFdTZcj+ex/2gPorzcxz+0UKkKftz4XK0wbJwSvYvoGeBtMuxcMrnUgPg4SDN6Zkfv
 pmYBWGaSOtNQoiQwxOODBkbQbigJRlfBYkCuwTKcrvSabO3+Dj9tdmeZSqsKKyXiu4q4k/2EGTB
 WhBfBrPyaA4XjtwvymVig/bS26erBTFMeIqbW9mKUNA4t6rGCbqnkorwjxdNMwnYuAuNATGbUR7
 qo0tD1/jKid7jlUHuNmgjEBHZzDkjCrrs1tOJMudln5DoA5xiOKFLL/eLEHKyt/JenoLhP468jT
 RRNeHVZSu9CWpyDysBrm689gHBaHVj6z8K1n2T2C72HojUVct3lQSnDZCtBgfP+TGulqlHjf+Cv
 BcRbpTwt7enPFHyHz2OVW1FfnEq8vC+ggBk0ydRk8aFF2GFyhlDeL9+i9TqFOziY9CSPKy/Uu8V
 Z1vXcQSiBvEmmRyJV7us+M2MlIJISIW17E9vxWGAHf+t5WX+S8sz8hnx7agaymSsqjEvllO1Npm
 iw1RGWmOnJlUAlz8z+90O1hLAAN91xzyK0vV1QZU+W5ft35UHgMHu4epSb6eUzKITDm+9QkC4A/
 hUnFhNj1GxWuTmALS5LSTspVDGayLkh8A4dcXjgDAAyydxnqmqqjUTZPLoY5zofBYQQIXZQvQj9
 U5H7G6V60tnvBcw==
X-Received: by 2002:a05:6a00:1c98:b0:8e9:301c:89d9 with SMTP id
 d2e1a72fcca58-8f212c97208mr2417231b3a.39.1797539328573; 
 Thu, 17 Dec 2026 12:28:48 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.28.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:28:48 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Christian Koue Muf <ckm@napatech.com>,
 Serhii Iliushyk <sil-plv@napatech.com>
Subject: [PATCH v2 01/22] net/ntnic: do not set flow error on success
Date: Thu, 17 Dec 2026 12:27:13 -0800
Message-ID: <20261217202845.1535754-2-stephen@networkplumber.org>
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

eth_flow_query() reports an error of "Success" before returning 0.
Since rte_flow_error_set() assigns its code to rte_errno, this clears
rte_errno on a successful query. The error struct is only meaningful
when a call fails.

Fixes: 75216f73259f ("net/ntnic: support flow query with count action")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/ntnic/ntnic_filter/ntnic_filter.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/ntnic/ntnic_filter/ntnic_filter.c b/drivers/net/ntnic/ntnic_filter/ntnic_filter.c
index cace4f1f71..25556967f5 100644
--- a/drivers/net/ntnic/ntnic_filter/ntnic_filter.c
+++ b/drivers/net/ntnic/ntnic_filter/ntnic_filter.c
@@ -1353,7 +1353,6 @@ static int eth_flow_query(struct rte_eth_dev *eth_dev,
 		return -1;
 	}
 
-	rte_flow_error_set(err, 0, RTE_FLOW_ERROR_TYPE_NONE, NULL, "Success");
 	return 0;
 }
 
-- 
2.53.0


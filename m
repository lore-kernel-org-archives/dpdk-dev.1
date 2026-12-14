Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC7F606A329
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 10:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=eVMTXnZO
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8305B40083;
	Mon, 14 Dec 2026 11:12:57 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 1340D40050;
 Mon, 14 Dec 2026 11:12:53 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id E1FC26000087;
 Mon, 14 Dec 2026 11:12:52 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M9Df9Vp6tbBe; Mon, 14 Dec 2026 11:12:51 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id C8FDE60000A8;
 Mon, 14 Dec 2026 11:12:50 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com C8FDE60000A8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1797243170;
 bh=/RoW4VcHrVrJDUrsT/c+72+faXkbC5IXi4eaIFAyEvU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=eVMTXnZOrV+BqU4Icobkrb05Y3d1uvcFeQNbktXWPM/7QpWzeEs0ZQt+ZMPziyWXD
 ebL6bq56u8b/z1KSZdYTdTpqSLJqBhMF7jyDS6+omdn3vPCN4EMKJ8yoHTpbAlikkB
 rdQUxpO9x2RWU9Qf3/Ztz47Ni/deh1vUVRJjzA10lfCmPhCHOcGlaewn7xQEX5+no/
 7Wtj4TNXoDdjJAKUGvPLsT9ZkyV91BcGW3gJVfe5985/3c6itTt0OBXyxmbmPNwLlF
 dE/t/BwDfvSqGpAu3tuAvni1DAXCEZC5lmFgpXiAYp0d3fbPTZ0Uuja2ZOPlegKVml
 ZF/FaUCq8+CZw==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id ECCC718000AC;
 Mon, 14 Dec 2026 18:12:49 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com,
	stable@dpdk.org
Subject: [PATCH v3-S1 1/6] net/dpaa2: fix flow item allocation for END
Date: Mon, 14 Dec 2026 15:42:43 +0530
Message-ID: <20261214101248.940244-2-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214101248.940244-1-prashant.gupta_3@nxp.com>
References: <20261211130356.88574-1-prashant.gupta_3@nxp.com>
 <20261214101248.940244-1-prashant.gupta_3@nxp.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jun Yang <jun.yang@nxp.com>

Flow item conversion starts scanning at the second item, reading past
the end of an END-only pattern. It also writes the END terminator
past the allocation for nonempty patterns.

Scan from index zero and allocate space for the END terminator.

Fixes: 9ec293434e90 ("net/dpaa2: support tunnel inner protocol flow matching")
Cc: stable@dpdk.org

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/net/dpaa2/dpaa2_flow.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/net/dpaa2/dpaa2_flow.c b/drivers/net/dpaa2/dpaa2_flow.c
index 979ab4cae0..3d3311d6f3 100644
--- a/drivers/net/dpaa2/dpaa2_flow.c
+++ b/drivers/net/dpaa2/dpaa2_flow.c
@@ -1,5 +1,5 @@
 /* SPDX-License-Identifier: BSD-3-Clause
- * Copyright 2018-2022 NXP
+ * Copyright 2018-2022,2026 NXP
  */
 
 #include <sys/queue.h>
@@ -4735,11 +4735,9 @@ dpaa2_flow_item_convert(const struct rte_flow_item pattern[],
 	struct rte_dpaa2_flow_item *new_pattern;
 	int num = 0, tunnel_start = 0;
 
-	while (1) {
+	while (pattern[num].type != RTE_FLOW_ITEM_TYPE_END)
 		num++;
-		if (pattern[num].type == RTE_FLOW_ITEM_TYPE_END)
-			break;
-	}
+	num++; /* Include the END item. */
 
 	new_pattern = rte_malloc(NULL, sizeof(struct rte_dpaa2_flow_item) * num,
 				 RTE_CACHE_LINE_SIZE);
-- 
2.43.0


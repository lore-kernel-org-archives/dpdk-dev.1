Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8732E606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=FFNR22HW
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AB20142D97;
	Thu, 10 Dec 2026 13:30:04 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id E297540150
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:53 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id BED7660000B1;
 Thu, 10 Dec 2026 13:29:53 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WzcfIEH5jYI7; Thu, 10 Dec 2026 13:29:53 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 2529B60000AA;
 Thu, 10 Dec 2026 13:29:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 2529B60000AA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905793;
 bh=k/GJNXtWN40dFrPrWqz7aXTmuqj1AEfnV2m4bwaDfo8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=FFNR22HWGzwQVgNlrp2n2Q011GQ7siZ5DdzZh64ADQ2psxjQFfj9wp5+LdjjEwZKA
 04YiAwJFh767J2HsLPcYrzuHkIiBv5TcQVehGtuQg6JcKri0W1qFrAJXFxPRqV5HAx
 BCQ9f0Y3uwe9QrILbvI04vDNfUV7Ml4gUtHJ7Ogy8y4FhJ+K5gWIorl/ZUfu5xalAd
 2S7OUf01edl2K7fzK3zdInNIBsmOVgrn2EWF3yk20zEVzWlZZ9s5MxWKT5mCuZ57Xo
 N4DpwfVgkaan1wjGhWLU7HiMAxkWu0DNbGn/fCnojKBTBCNV6UQpYDR1IwO2YnaOz2
 ga8Bi+zwq/vMA==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 4725618000B6;
 Thu, 10 Dec 2026 20:29:51 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 15/60] net/dpaa2: fix flow item allocation for END terminator
Date: Thu, 10 Dec 2026 17:58:56 +0530
Message-ID: <20261210122942.1609436-16-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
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

Flow item conversion allocates space for the non-END items only,
then writes the END terminator past the allocated array. The counting
loop also skips the first item, causing an out-of-bounds read when
the pattern contains only END.

Count items starting at index zero and include the END terminator
in the allocation. Preserve the existing item conversion and
soft-parser handling.

Fixes: 9ec293434e90 ("net/dpaa2: support tunnel inner protocol flow matching")

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/net/dpaa2/dpaa2_flow.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/dpaa2/dpaa2_flow.c b/drivers/net/dpaa2/dpaa2_flow.c
index 3015fa58a2..73ed4ff33b 100644
--- a/drivers/net/dpaa2/dpaa2_flow.c
+++ b/drivers/net/dpaa2/dpaa2_flow.c
@@ -4647,11 +4647,9 @@ dpaa2_flow_item_convert(const struct rte_flow_item pattern[],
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


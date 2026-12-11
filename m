Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FA6606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 13:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=n//Bb+Ud
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4D656427E3;
	Fri, 11 Dec 2026 14:04:07 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 7DEE942707;
 Fri, 11 Dec 2026 14:04:03 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id 5598E60000AE;
 Fri, 11 Dec 2026 14:04:03 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GH9xAfV5Y8ST; Fri, 11 Dec 2026 14:04:00 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 8529960000B2;
 Fri, 11 Dec 2026 14:03:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 8529960000B2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796994239;
 bh=OOtbr4pfBgbO8ZkMDPR+9YuB/mcLy3vsI+aOhxoTnFM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=n//Bb+UdjvWuGlpkporm0z22ONXw+NO22HbPRTlH4iyHyaVlUSsR2KSZfwrrl5UqQ
 Dlhs+O8i08L8TnKH6UDZ+PcaDDfu3zwY9gmJ854RLA9Ql/lJAj1yl7Dvjs2eN03xsC
 9wT8cfRGZHK4fiIDNeTryx94oFlSUFy2ZJHaF9Puwu1WXbxmRWZwgE54kqJYN6J+8R
 e19bL6sosFYMYdM+6DYKRU1v3AkJZugfvD4c9T4f2VE7JnfnhpQ8ABwqwG5qwaEMOe
 /nPECc0yUDoWJDEL+uktKCtN8GWnI4pgEVM6khWC4zf8V59XaX7m5/0Y49iFj1nI1I
 iJI9Ann23dwOg==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id AA26A1800229;
 Fri, 11 Dec 2026 21:03:58 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com,
	stable@dpdk.org
Subject: [PATCH v2 2/6] net/dpaa2: fix Rx annotation fast-path checks
Date: Fri, 11 Dec 2026 18:33:52 +0530
Message-ID: <20261211130356.88574-3-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211130356.88574-1-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
 <20261211130356.88574-1-prashant.gupta_3@nxp.com>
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

The Rx fast path can report an Ethernet packet type when the MAC
present flag is clear. Its mask also includes reserved bits and
misses some frame attribute extension flags.

Require the MAC present flag and use named masks for FAF and FAFE.

Fixes: 7ec5e530f9fd ("net/dpaa2: optimize Rx path packet parsing")
Fixes: 2375f8792bf2 ("net/dpaa2: support VLAN TCI population from HW parser")
Cc: stable@dpdk.org

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h | 18 ++++++++++++++++--
 drivers/net/dpaa2/dpaa2_rxtx.c               |  7 ++++---
 2 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h b/drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h
index a670098958..4b655f5a9e 100644
--- a/drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h
+++ b/drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
  *   Copyright (c) 2016 Freescale Semiconductor, Inc. All rights reserved.
- *   Copyright 2016,2019,2022,2024 NXP
+ *   Copyright 2016,2019,2022,2024,2026 NXP
  *
  */
 
@@ -14,6 +14,8 @@
 #ifndef _DPAA2_HW_DPNI_ANNOT_H_
 #define _DPAA2_HW_DPNI_ANNOT_H_
 
+#include <rte_bitops.h>
+
 #ifdef __cplusplus
 extern "C" {
 #endif
@@ -49,7 +51,7 @@ struct dpaa2_annot_hdr {
 	/**<	word2: Time Stamp (8 bytes)*/
 	uint64_t word2;
 
-	/**<	word3: Next Hdr + FAF Extension + FAF (2 + 2 + 4 bytes)*/
+	/**<	word3: Next Hdr + FAFE + Reserved + FAF (2 + 1 + 1 + 4 bytes)*/
 	uint64_t word3;
 
 	/**<	word4: Frame Annotation Flags-FAF (8 bytes) */
@@ -125,6 +127,18 @@ struct dpaa2_annot_hdr {
 #define L2_MPLS_PARSING_ERROR			BIT_POS(2)
 #define L2_ARP_PRESENT				BIT_POS(1)
 #define L2_ARP_PARSING_ERROR			BIT_POS(0)
+
+#define DPAA2_ANNOT_WORD3_FAF_MASK	RTE_GENMASK64(31, 0)
+#define DPAA2_ANNOT_WORD3_FAFE_MASK	RTE_GENMASK64(47, 40)
+
+#define DPAA2_ANNOT_WORD3_ETH_FLAGS \
+	(L2_ETH_MAC_PRESENT | L2_ETH_MAC_UNICAST | \
+	 L2_ETH_MAC_MULTICAST | L2_ETH_MAC_BROADCAST)
+
+#define DPAA2_ANNOT_WORD3_SLOW_PARSE_MASK \
+	((DPAA2_ANNOT_WORD3_FAF_MASK & ~DPAA2_ANNOT_WORD3_ETH_FLAGS) | \
+	 DPAA2_ANNOT_WORD3_FAFE_MASK)
+
 /**
  * Macrso to define bit position in word4
  */
diff --git a/drivers/net/dpaa2/dpaa2_rxtx.c b/drivers/net/dpaa2/dpaa2_rxtx.c
index df3eefc134..7d0e2c6a39 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause
  *
  *   Copyright (c) 2016 Freescale Semiconductor, Inc. All rights reserved.
- *   Copyright 2016-2024 NXP
+ *   Copyright 2016-2024,2026 NXP
  *
  */
 
@@ -305,8 +305,9 @@ dpaa2_dev_rx_parse(struct rte_mbuf *mbuf, void *hw_annot_addr)
 				*dpaa2_timestamp_dynfield(mbuf));
 	}
 
-	/* Check detailed parsing requirement */
-	if (annotation->word3 & 0x7FFFFC3FFFF)
+	/* Only ordinary Ethernet flags are handled by the fast path. */
+	if (unlikely(!(annotation->word3 & L2_ETH_MAC_PRESENT) ||
+		(annotation->word3 & DPAA2_ANNOT_WORD3_SLOW_PARSE_MASK)))
 		return dpaa2_dev_rx_parse_slow(mbuf, annotation);
 
 	/* Return some common types from parse processing */
-- 
2.43.0


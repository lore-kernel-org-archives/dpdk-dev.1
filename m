Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F57606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=e3ZRRNHs
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 99065427DA;
	Thu, 10 Dec 2026 13:30:06 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id B61E640EE3;
 Thu, 10 Dec 2026 13:29:55 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id 9332C600009D;
 Thu, 10 Dec 2026 13:29:55 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UZ5hnFmB4Stp; Thu, 10 Dec 2026 13:29:54 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 2FF9860000AC;
 Thu, 10 Dec 2026 13:29:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 2FF9860000AC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905794;
 bh=TH4L9+H/++uttYSrA6eVg7Geyw/a/kmGOAti0h/kbio=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=e3ZRRNHsvQcJ1s7xJ5Ng7w/WQbf1v5BwQpC+a0KfGTi/ctSKJ6nAipNFELmakXXhD
 iDMI2rWPqTK9uP0OkG2Y4Myf/PICB9iqGLxpmMAfnStZOTofpMALulO++9n4amShdy
 h6qsu/+UOl/8K4eA7jHjLEo0i1xFCfvrwsBA3klxdF3c3w1ZEkFdrn8a/RzvbuUKLf
 aIqmaNLqYxxO/Dx1Z32VZkX4ciTvI+y7BpMlKwLFm12cjG2eTdPWbs2yiDtBNlUj+5
 ZS5sD3Mpg79Us3dfTfRtZzBCr+NPnoRnHiEExX2lteRSQUS7wjUcmihOteFNL4LKvg
 0uqPJrRhlou0A==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 9F8191800229;
 Thu, 10 Dec 2026 20:29:52 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com,
	stable@dpdk.org
Subject: [PATCH 16/60] net/dpaa2: fix annotation fast-path eligibility checks
Date: Thu, 10 Dec 2026 17:58:57 +0530
Message-ID: <20261210122942.1609436-17-prashant.gupta_3@nxp.com>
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

The annotation fast path excludes the Ethernet MAC-present flag from
its slow-path mask but does not require that flag to be set. A matching
word4 value can therefore produce an Ethernet packet type even when
the annotation does not indicate an Ethernet header.

The hard-coded mask also includes reserved bits while checking only
part of the frame attribute flags extension (FAFE).

Require the Ethernet MAC-present flag before using the fast path.
Replace the literal mask with named FAF and FAFE field masks, excluding
reserved bits and covering the complete FAFE field. Keep the existing
word4 matches and slow-path decoder unchanged.

Fixes: 7ec5e530f9fd ("net/dpaa2: optimize Rx path packet parsing")
Fixes: 2375f8792bf2 ("net/dpaa2: support VLAN TCI population from HW parser")
Cc: stable@dpdk.org

Signed-off-by: Jun Yang <jun.yang@nxp.com>
---
 drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h | 18 ++++++++++++++++--
 drivers/net/dpaa2/dpaa2_rxtx.c               |  5 +++--
 2 files changed, 19 insertions(+), 4 deletions(-)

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
index 90f60eaf10..6b64cf1128 100644
--- a/drivers/net/dpaa2/dpaa2_rxtx.c
+++ b/drivers/net/dpaa2/dpaa2_rxtx.c
@@ -559,8 +559,9 @@ dpaa2_dev_rx_parse(const struct dpaa2_dev_priv *priv,
 				*dpaa2_timestamp_dynfield(mbuf));
 	}
 
-	/* Check detailed parsing requirement */
-	if (unlikely(annotation->word3 & 0x7FFFFC3FFFF))
+	/* Only ordinary Ethernet flags are handled by the fast path. */
+	if (unlikely(!(annotation->word3 & L2_ETH_MAC_PRESENT) ||
+		(annotation->word3 & DPAA2_ANNOT_WORD3_SLOW_PARSE_MASK)))
 		return dpaa2_dev_rx_parse_slow(mbuf, annotation, priv->sp_protocol);
 
 	/* Return some common types from parse processing */
-- 
2.43.0


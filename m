Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70552606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=FiTUD+pn
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 481C74014C;
	Mon, 14 Dec 2026 14:52:37 +0100 (CET)
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com
 [67.231.156.173])
 by mails.dpdk.org (Postfix) with ESMTPS id 14AE340150
 for <dev@dpdk.org>; Thu, 10 Dec 2026 10:57:54 +0100 (CET)
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
 by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BA985UK4107632 for <dev@dpdk.org>; Thu, 10 Dec 2026 01:57:54 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pfpt0220; bh=X
 SX7+FdSuAOeEkH9cZrlpP4HyaVaEko9D7kI+5k42XI=; b=FiTUD+pnL0IEbwcKE
 eA9wwusT835nNgsmO4LoC9+5UBpqYLNobKLa4fHo5GQLfFlASHI9Y6ghaHG8X3sz
 sQmLyMb1YkuWleRHzzEfsM0eO4pIewT7UjfG4wFFUVIVjWNq6QUlSRaqmcuk8gd4
 eHI3fSRFCb6E/KVbsgBaAfTflLMT5LWnRUPuLMBjKST0g6kPuzRWr5XtaozM5ek4
 AuM3lUQ7o/+DNW0jT4/OmzKvjqjw7pxNR7ESW2f0sRHKme6LzFmV6G1X8E671jpp
 EblPt8/su0K5bHBoO+iMgvmzyxxMR82PrIRZwzDnMsASE6KMPmlrNHTgEmqps+4Q
 MtarQ==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
 by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jfs6c07gj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <dev@dpdk.org>; Thu, 10 Dec 2026 01:57:53 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 01:57:52 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 01:57:52 -0800
Received: from kdhanawade.marvell.com (unknown [10.29.45.45])
 by maili.marvell.com (Postfix) with ESMTP id 2797A3F70B6;
 Thu, 10 Dec 2026 01:57:49 -0800 (PST)
From: Alok Mishra <almishra@marvell.com>
To: Nithin Dabilpuram <ndabilpuram@marvell.com>, Kiran Kumar K
 <kirankumark@marvell.com>, Sunil Kumar Kori <skori@marvell.com>, Satha Rao
 <skoteshwar@marvell.com>, Harman Kalra <hkalra@marvell.com>
CC: <dev@dpdk.org>, <jerinj@marvell.com>, Ashwin Sekhar T K
 <asekhar@marvell.com>
Subject: [PATCH v2 2/2] common/cnxk: use cas128 to update pool op range on
 cn20k
Date: Thu, 10 Dec 2026 14:56:33 +0500
Message-ID: <20261210095633.2332118-2-almishra@marvell.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210095633.2332118-1-almishra@marvell.com>
References: <20261209062756.2281399-2-almishra@marvell.com>
 <20261210095633.2332118-1-almishra@marvell.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX9WupUwnY60Jd
 UOBiDX+cmzsD2kJuO+yXpga6u8nNiAX0pWLmRzbUSJ3ZsrssU+HNumCOHYzAEW/d1+4oym5arD5
 0QNGGxjvR5EMSjVG2/DXPcJG32TyV/Q=
X-Authority-Analysis: v=2.4 cv=WdOZ+EhX c=1 sm=1 tr=0 ts=6b1a77a1 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=QXcCYyLzdtTjyudCfB6f:22 a=M5GUcnROAAAA:8 a=XhxYLYGZofHehPydlugA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: jbH4TEbJcRztZvR9FuyN98cMYpORa5UL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX9t8TLSPzfNrm
 Kg7RHYfW8eD7jqNqFCFtZLWfLII6PEgZBoEcTOW/ZnzNtoupL6yZ6iO47R2cKzUesLCDDUWHgO5
 tPrSO74PeSydUqUq0s4r1jTBbtDZ4I0k4TZLYWesf3JvggSuj9pwV1AJJIWANloe1otJmQLFHMQ
 uafcFoWJkquMo3dTb51owkjWcX/j9+4Cm2kn3Q/OZXTfkwG+EGUVMQnhh+RKH+/UrZ8ROrcfHEr
 ivFPPJEEwOC11IKgJ84S8cR8ryW+ktqU7trfhB/Scb2M8+wlRtXg12dMQ8s1EkOXNTM1anvN1BF
 yFViiP7FIVHfUJT7TFy9TqgKbym1HBSm+P3xPhLuA0w26OaL5LOfD/MTXuD2ADJ2Z7Q+UvuYR/5
 fY2pxDPTO80/H+X8wVHm3LOLMjtwxzzH2VxbmfrxlUmwguUaoqMYMuDsxRSEPsGYONmEdgbA2V3
 P/1klC5P15Abc0Y/khA==
X-Proofpoint-ORIG-GUID: jbH4TEbJcRztZvR9FuyN98cMYpORa5UL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Mailman-Approved-At: Mon, 14 Dec 2026 14:52:31 +0100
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

From: Ashwin Sekhar T K <asekhar@marvell.com>

Use CAS128 write to update ptr_start/ptr_end in the pool
(or halo) context on CN20K instead of STP.

Signed-off-by: Ashwin Sekhar T K <asekhar@marvell.com>
---
 drivers/common/cnxk/roc_io.h  | 2 +-
 drivers/common/cnxk/roc_npa.c | 9 +++++++--
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/common/cnxk/roc_io.h b/drivers/common/cnxk/roc_io.h
index 131578e625..98f25fdbd2 100644
--- a/drivers/common/cnxk/roc_io.h
+++ b/drivers/common/cnxk/roc_io.h
@@ -48,7 +48,7 @@
 
 #if defined(__clang__)
 static __plt_always_inline void
-roc_atomic128_cas_noreturn(uint64_t swap0, uint64_t swap1, int64_t *ptr)
+roc_atomic128_cas_noreturn(uint64_t swap0, uint64_t swap1, uint64_t ptr)
 {
 	register uint64_t x0 __asm("x0") = swap0;
 	register uint64_t x1 __asm("x1") = swap1;
diff --git a/drivers/common/cnxk/roc_npa.c b/drivers/common/cnxk/roc_npa.c
index 176a26dc6a..95ca7ba5f4 100644
--- a/drivers/common/cnxk/roc_npa.c
+++ b/drivers/common/cnxk/roc_npa.c
@@ -42,8 +42,13 @@ roc_npa_pool_op_range_set(uint64_t aura_handle, uint64_t start_iova,
 	lim[reg].ptr_start = PLT_MIN(lim[reg].ptr_start, start_iova);
 	lim[reg].ptr_end = PLT_MAX(lim[reg].ptr_end, end_iova);
 
-	roc_store_pair(lim[reg].ptr_start, reg, start);
-	roc_store_pair(lim[reg].ptr_end, reg, end);
+	if (roc_model_is_cn20k()) {
+		roc_atomic128_cas_noreturn(lim[reg].ptr_start, reg, start);
+		roc_atomic128_cas_noreturn(lim[reg].ptr_end, reg, end);
+	} else {
+		roc_store_pair(lim[reg].ptr_start, reg, start);
+		roc_store_pair(lim[reg].ptr_end, reg, end);
+	}
 }
 
 void
-- 
2.34.1


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8568E606A32D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=aGMPvqK2
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6FD9C40BA0;
	Wed,  9 Dec 2026 12:06:01 +0100 (CET)
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com
 [67.231.148.174])
 by mails.dpdk.org (Postfix) with ESMTPS id D2CF04021E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 07:28:17 +0100 (CET)
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
 by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B95k95o3828157 for <dev@dpdk.org>; Tue, 8 Dec 2026 22:28:16 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=pfpt0220; bh=dauGuyAiz82GEpwgN/YSxlR
 qNxX3b1hwz+iYIA68lBg=; b=aGMPvqK2GJEX67rW3eaaBSnG51XZ2iJ/B+a3NX8
 NHiYPXeKndlP4ChjKhnZgZMNlS9ndFOQBOl6RvKWOgneED7p9OayV2G8U0u2QN62
 gsAXBdwmTgArJ9a1G3nmxYou4IpcrdR9HN4ZYzHGjavjDybOcCg0hG4FiJPORvKV
 K+eor+gsbUk2TaTe7RIh9bimkwqSkRi9HcriXAQpIkA/Cq/JkxDD3dAqc3X9SDsj
 C6gJGVSXMvD+9TSlE4JI40jeN4CE5DznbayA0uAdKrSrzzY9LQ5PFQvp+BHZXTzz
 X/dpPd+YF5y2yn0cnH0pIN/V2JNeA4sQUmzGiGFxsE/K7iQ==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
 by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jf11085ed-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <dev@dpdk.org>; Tue, 08 Dec 2026 22:28:15 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Tue, 8 Dec 2026 22:28:15 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Tue, 8 Dec 2026 22:28:15 -0800
Received: from kdhanawade.marvell.com (unknown [10.29.45.45])
 by maili.marvell.com (Postfix) with ESMTP id CB3DD5B6940;
 Tue,  8 Dec 2026 22:28:12 -0800 (PST)
From: Alok Mishra <almishra@marvell.com>
To: Nithin Dabilpuram <ndabilpuram@marvell.com>, Kiran Kumar K
 <kirankumark@marvell.com>, Sunil Kumar Kori <skori@marvell.com>, Satha Rao
 <skoteshwar@marvell.com>, Harman Kalra <hkalra@marvell.com>
CC: <dev@dpdk.org>, <jerinj@marvell.com>
Subject: [PATCH 1/2] common/cnxk: update RVU PF vector count
Date: Wed, 9 Dec 2026 11:27:55 +0500
Message-ID: <20261209062756.2281399-1-almishra@marvell.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Proofpoint-ORIG-GUID: 24w7c_Xn8BKiRYMcqL9O3uLKKGRzVsMe
X-Authority-Analysis: v=2.4 cv=VKdIDNPX c=1 sm=1 tr=0 ts=6b18f4ff cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8 a=AmKkHK2Wni-RW07CWqEA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: 24w7c_Xn8BKiRYMcqL9O3uLKKGRzVsMe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX59Eqg2K+vpu0
 XVB5GpW3kC6xB/X9pE04kSAWdzl9a2TKcMBBXuezTQzYwRgvwsoje8mBptY4QqTG6jSKAvu5XVP
 XsoPLiArpBv46Jyhs6kjoRQ18mthLF15tElC0AYlMAJyIjjhyScb2zh12/WPA8fpMA+KirRgSSl
 cbJXOGHtPb+7O9eGrfSKDEo2BE1ocY1/UUa3pARFqDKTkoLCT08PG6bhOlIK7SpAPkFqpG8aKQV
 ww/4z7dR9WMfWTEb60BK6ZTKelQI8bDQ8lmQjhzfq825mPuN8t3+lEABLJ7IvbBw/EoXJiXJoE7
 NuTXAQrSY0yC9wtpwB0iwYBnH/03qbAyA2y0aicpinmcI3VWjI0aVGWoEtaFEvSZsq8ogoP2Xfs
 yg/aG15fa9453raKiyon8GmevhXI6K02R5QzUC3NFMjN2/jE5OnHMruGx/taCX3aA8zgwI6I6iC
 wEosl1PvjElNt8ieJ1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX1c33GVsRbMqu
 CuZgHHk9UXnWKBehxxgegOlddVzx6SAYrvJ3/QoS2nWewGKP7SD4OukQw0eCg0W72DmsmvjlZIh
 Yw/y+NanycOOkwAMBbLLgiGM8yAhrvk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Mailman-Approved-At: Wed, 09 Dec 2026 12:05:56 +0100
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

From: Harman Kalra <hkalra@marvell.com>

With new vectors added to support ALT_AF feature, APPF mbox interrupt
vector has been changed

Signed-off-by: Harman Kalra <hkalra@marvell.com>
---
 drivers/common/cnxk/hw/rvu.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/common/cnxk/hw/rvu.h b/drivers/common/cnxk/hw/rvu.h
index 01f19b0a16..77f6637716 100644
--- a/drivers/common/cnxk/hw/rvu.h
+++ b/drivers/common/cnxk/hw/rvu.h
@@ -187,7 +187,7 @@
 #define RVU_MBOX_PF_INT_VEC_VFPF_MBOX1	(0x5ull)
 #define RVU_MBOX_PF_INT_VEC_VFPF1_MBOX0 (0x6ull)
 #define RVU_MBOX_PF_INT_VEC_VFPF1_MBOX1 (0x7ull)
-#define RVU_MBOX_PF_INT_VEC_AFPF_MBOX	(0x8ull)
+#define RVU_MBOX_PF_INT_VEC_AFPF_MBOX	(0x30ull)
 
 #define RVU_MBOX_PF_VFPF_INTX(a)	 (0x1000 | (a) << 3)
 #define RVU_MBOX_PF_VFPF_INT_W1SX(a)	 (0x1020 | (a) << 3)
-- 
2.34.1


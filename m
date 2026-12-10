Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9CA606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=Y5vjL1Va
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6D71B400D2;
	Mon, 14 Dec 2026 14:52:36 +0100 (CET)
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com
 [67.231.156.173])
 by mails.dpdk.org (Postfix) with ESMTPS id A2C8E40150
 for <dev@dpdk.org>; Thu, 10 Dec 2026 10:57:45 +0100 (CET)
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
 by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BA984DP4107602 for <dev@dpdk.org>; Thu, 10 Dec 2026 01:57:44 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pfpt0220; bh=d
 auGuyAiz82GEpwgN/YSxlRqNxX3b1hwz+iYIA68lBg=; b=Y5vjL1Va8Jcet5/6C
 VG8eIcyiBij4TNoK+pG2KJ6h9v3h1Fybj372erTFU+Np6FD3hpBFFQkAFgaZcIqm
 TXVTYYw1ikp/IUE6BiMEuFEPsc7UtMg0ktxIbJFRDzoe9klXJQfFVWJNb66yFVFj
 D3srb0ntL6qXLfrhx05xEeGsjJOxEqS/H/indMJ65qLEeD1T5TOMJSlfYGnnn5Le
 sAX7/lR5l90l/DQtnuZ1OXa6o6h38TJvtiAPREfQLLZgg2HRvjjPNSsL3cvS12EM
 bw9tCkVJfHqYyaIG6B+GztLGuZOTLyznoQ4rxAbzxbOrCXDdYnQK9oGZFBIPSRae
 9vCWQ==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
 by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jfs6c07g3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <dev@dpdk.org>; Thu, 10 Dec 2026 01:57:44 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 01:57:43 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 01:57:43 -0800
Received: from kdhanawade.marvell.com (unknown [10.29.45.45])
 by maili.marvell.com (Postfix) with ESMTP id 9F9BE3F70B6;
 Thu, 10 Dec 2026 01:57:40 -0800 (PST)
From: Alok Mishra <almishra@marvell.com>
To: Nithin Dabilpuram <ndabilpuram@marvell.com>, Kiran Kumar K
 <kirankumark@marvell.com>, Sunil Kumar Kori <skori@marvell.com>, Satha Rao
 <skoteshwar@marvell.com>, Harman Kalra <hkalra@marvell.com>
CC: <dev@dpdk.org>, <jerinj@marvell.com>
Subject: [PATCH v2 1/2] common/cnxk: update RVU PF vector count
Date: Thu, 10 Dec 2026 14:56:32 +0500
Message-ID: <20261210095633.2332118-1-almishra@marvell.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209062756.2281399-2-almishra@marvell.com>
References: <20261209062756.2281399-2-almishra@marvell.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX64BMg2WmKw6i
 eckaB2k4hPTao9KXXy51teTIwEbCgd6b/Pu4aqvDLSe79zE83fzSsp2k6WaS97FBMd3JVRCF4ZG
 a10Arp84JIRsbHaARormE0mnhcwtAtg=
X-Authority-Analysis: v=2.4 cv=WdOZ+EhX c=1 sm=1 tr=0 ts=6b1a7798 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=QXcCYyLzdtTjyudCfB6f:22 a=M5GUcnROAAAA:8 a=AmKkHK2Wni-RW07CWqEA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: t_ZCYVT5L9V6HcCGzYsiOxJVpexZSrDd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfXwvC81x5ufi80
 55nj9NgJZgQjRr7a43sCDpcKsnut5FAy4toe/Zaxs3j/uSGg9ZTmRCRmbDMTc6VguUiN77i2Stn
 r4Y1maQE6kKdKNDo9qtjV9jRkpbEvAMZCBmhmEf4RjxTyqhafwipJ75Dgf0/VBagAe0OlCO/iq2
 onfsmI5JuTAgiMqkcHZ5WykgR9M2fzr/g/WUogl3dOl8C6MAQjoYvUI9L6fcIbeomX+g4Hm7yvO
 wCxHpqTxs+8HnjMepKvUudPGRkY3EQhaphuVB4isLqFCnv6cZCMPIQeDok/Ay065guctuKrrJhC
 lmCv1OoJaokJWECPnFRx0wuThkXV0E4vvPfCR0CAwTNv8SnNjhnDOTqMSyczsHpI47PWmz81Wmf
 XTfugXbRwFL7BSWnuuI1GMJq2oa5qbfCa7PXm0viulufn/KhJYqu8jh9Xi1o17fZZxQ6w53RMEk
 ifUffoev//NnYkTs/Sw==
X-Proofpoint-ORIG-GUID: t_ZCYVT5L9V6HcCGzYsiOxJVpexZSrDd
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


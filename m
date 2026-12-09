Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F052606A335
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=dTptdw3J
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3398A40DFB;
	Wed,  9 Dec 2026 12:06:02 +0100 (CET)
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com
 [67.231.148.174])
 by mails.dpdk.org (Postfix) with ESMTPS id 575D94021E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 07:28:30 +0100 (CET)
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
 by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B95k95q3828157 for <dev@dpdk.org>; Tue, 8 Dec 2026 22:28:28 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pfpt0220; bh=D
 SMJ7+INY8zCVjCVGXAvwx9SfSU1tZ6KvLy3bV+R+RI=; b=dTptdw3J3bfhM5SDy
 0u22QRTTx4g0Kl/4+VIIfFlWTnPw2th7SKftUwrAKgFjhcqicF08cvMn6gB/csv/
 Vr1CymfkZP+f02gZuJ3oEW+ZFI69LAIGb5gXgmpF+PNoCK/Niyz0GoQgECvSWzKo
 cjvOLn8NhtttN1npC8a1Ub/SxM0p8SlwfRaCEZpGRpzvokaofFHCXkqMe/vVs/e3
 dFOc7LfzgY0P0jZB2/HxvJrHEBgL1Xgd5fMsL8ms6HSrT4GTiDrw5BmNXRe25h62
 EQr0NU5bXsbhvdXwNPyFmJj4xpbsEUzVNumGepFe5flTAVKcV0G42iyoh5yurHYe
 DW0vw==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
 by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jf11085ey-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <dev@dpdk.org>; Tue, 08 Dec 2026 22:28:28 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Tue, 8 Dec 2026 22:28:28 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Tue, 8 Dec 2026 22:28:28 -0800
Received: from kdhanawade.marvell.com (unknown [10.29.45.45])
 by maili.marvell.com (Postfix) with ESMTP id 6DFF95B6940;
 Tue,  8 Dec 2026 22:28:25 -0800 (PST)
From: Alok Mishra <almishra@marvell.com>
To: Nithin Dabilpuram <ndabilpuram@marvell.com>, Kiran Kumar K
 <kirankumark@marvell.com>, Sunil Kumar Kori <skori@marvell.com>, Satha Rao
 <skoteshwar@marvell.com>, Harman Kalra <hkalra@marvell.com>
CC: <dev@dpdk.org>, <jerinj@marvell.com>, Ashwin Sekhar T K
 <asekhar@marvell.com>
Subject: [PATCH 2/2] common/cnxk: use cas128 to update pool op range on cn20k
Date: Wed, 9 Dec 2026 11:27:56 +0500
Message-ID: <20261209062756.2281399-2-almishra@marvell.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209062756.2281399-1-almishra@marvell.com>
References: <20261209062756.2281399-1-almishra@marvell.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Proofpoint-ORIG-GUID: akQ7MopE0qFymoVriZ74Jh4Q-86goAEp
X-Authority-Analysis: v=2.4 cv=VKdIDNPX c=1 sm=1 tr=0 ts=6b18f50c cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8 a=HIOS7DC7Y_afVhD5-XgA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: akQ7MopE0qFymoVriZ74Jh4Q-86goAEp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX81aT06apcH69
 LC4lstJcXc31BqSJXp92SMxuw52LLmLcBOWwp02YN3Q3wB6cZMmkC26IPA1eAtZkLX+Pzv6+eJv
 CzOW1xVCv6BsI35eJv8XhlIQoXmubAe89mAGasNs/1eFMflElq80xRoksCRM7z1nwhIfMZDPRKi
 leWDePMqXZct26drHNLQqtZ8r+BkOYHDycQ5qd8J2kgA7gUiKoYQjObaVjTiFYqkgcR9wIpvoVu
 rubGeyDXwizV/crtn/1macONH7chgNldeifhUFg+9lvztVbypqo4ExNJloSN3iVI6yAtsC0+/Fw
 mqRXTQzZfefhb1FEr+TZilL4UiQOEXXl7J0mtgdEGE4NiNFtrLVNJl588jAvQKh52azQKBBRecZ
 WbEoBmV3wPwPpoo/8KF5dqeQbRpIiYtQKkDCfcPuzndQKb60kh4n937fLBakNo9aCwEHpOHu0OL
 vB7sgul3VyH1M6bFtfQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX7HcyF50Y/+E+
 Xl4GoAwuLW7v4kw6ryB1V9fK+wnGSCQ1hB2tBEcTw0A5JByD+70y0igu26Jg5wHs5QG6M//ukpd
 Z2w8gD9/OqEQqWhBIzrjiXTsFqyzuJc=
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

From: Ashwin Sekhar T K <asekhar@marvell.com>

Use CAS128 write to update ptr_start/ptr_end in the pool
(or halo) context on CN20K instead of STP.

Signed-off-by: Ashwin Sekhar T K <asekhar@marvell.com>
---
 drivers/common/cnxk/roc_npa.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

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


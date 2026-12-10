Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C811F606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 17:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=Opz7aXwa
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 858E64029E;
	Thu, 10 Dec 2026 18:54:03 +0100 (CET)
Received: from mx0b-0016f401.pphosted.com (mx0a-0016f401.pphosted.com
 [67.231.148.174])
 by mails.dpdk.org (Postfix) with ESMTPS id ED34240041;
 Thu, 10 Dec 2026 18:54:01 +0100 (CET)
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
 by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAGGW5D3579187; Thu, 10 Dec 2026 09:54:00 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=pfpt0220; bh=wbhU/9OAnqH0GUA0atV8fyU
 9m3dRIPOOV6h+lV479qk=; b=Opz7aXwaS/ui50HBoLehof9aabD4L4Nc7iFUPyR
 wau7q22kYt70dMS7BDleJLHgKSKn7kYR/6RJM5R38F6C2e5dJsluLMNlvvacn+h8
 8/n5kcX9tPQATS9CyzHi0qA++Kq69haIBWeEwSJRnlY0NUXqTmhCP1EmWMUXrBhC
 cPkgWhLEIwhvoWzPSzccUrQrO7yn1QNaNws/yULnpiF4SQfXCjColOMioDbDoJYC
 QlVkYEam/ZHY2uFZPYF2YfRulof7cfwsqXwnLqpNHAxzIVxkpnjtiJyvgQEihqZm
 byyd3PaZ8MsiU6mBGv1ZsaTq0aYPB2XyN1cYuWgIxjnekew==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
 by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrujjgsh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 10 Dec 2026 09:53:59 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 09:53:58 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 09:53:58 -0800
Received: from kdhanawade.marvell.com (unknown [10.29.45.45])
 by maili.marvell.com (Postfix) with ESMTP id ACAD03F70A2;
 Thu, 10 Dec 2026 09:53:55 -0800 (PST)
From: Alok Mishra <almishra@marvell.com>
To: Nithin Dabilpuram <ndabilpuram@marvell.com>, Kiran Kumar K
 <kirankumark@marvell.com>, Sunil Kumar Kori <skori@marvell.com>, Satha Rao
 <skoteshwar@marvell.com>, Harman Kalra <hkalra@marvell.com>
CC: <dev@dpdk.org>, <jerinj@marvell.com>, Alok Mishra <almishra@marvell.com>, 
 <stable@dpdk.org>
Subject: [PATCH] net/cnxk: fix memory leak on TM add failure
Date: Thu, 10 Dec 2026 22:53:46 +0500
Message-ID: <20261210175346.2336472-1-almishra@marvell.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXzfG42RQx2dLu
 zL/V0zGUJj6uSzk6FO6iS7GdKxhYipIDdYo+FMBAAJ+BUKMJpk1ZyNKEbS8qvD1UurWJw7mXNpm
 dd77Atc47qjbzOB5WkEp1v8+xtpuJtunGBFopn9Mn2xAw3YrngM9N7a2u+uI8gNlGcDQl9nRohi
 j1QyY+MjcE30vk5iGGMluKiTjoBVj5uTQAOxUoEdf1bOWUWZrLTerBHyP05N9uPGUNv4/UKZJCL
 6dl99Muodbe8RXTDBw1/uTOZTdGjJt7trs0kNCf9PlpHx4ZLIEGsccs9n5Y3Ub3h/TfngGAD0nj
 3HMjJHMyHt5cjUzsr+5C/PmsHw1+bcbBWV223RTMfTRpnucXVC+4eDXng1GzCIr7XTbU7TMUR4y
 pROojGtHysfa46t9RpDYSEPMQY9leAzlGGDEFoTvVpkbkdW5XS9AY4rOiNQrhrAxczsfKi4w52D
 1qH+oka5LT2TKQ8PybA==
X-Proofpoint-ORIG-GUID: aniz3aH5NAnVBaZEn74RjAP8ce4R7jFl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX/d/oOb/46HLT
 mMhPzsbPYlTGyOxa+luIlqcqp4QYj/boYhQhZYgMHEqTZQSJ8jLqmxud5QzsDf3zTxUy50jTaft
 Lui9F6004XbJUf9/4gmW9nIbPHgJtPQ=
X-Authority-Analysis: v=2.4 cv=Y+RtIReN c=1 sm=1 tr=0 ts=6b1ae737 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=EAYMVhzMl8SCOHhVQcBL:22 a=8rWy6zfcAAAA:8 a=M5GUcnROAAAA:8
 a=rBQwO0Id8-bVoAhvwi0A:9 a=YjdVzJdQTyZRADMV7wFX:22 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: aniz3aH5NAnVBaZEn74RjAP8ce4R7jFl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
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

Free the node/profile buffers in cnxk_nix_tm_node_add() and
cnxk_nix_tm_shaper_profile_add() when the ROC add call fails.

Fixes: 4435371b8fb ("net/cnxk: add TM shaper and node operations")
Cc: stable@dpdk.org

Signed-off-by: Alok Mishra <almishra@marvell.com>
---
 drivers/net/cnxk/cnxk_tm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/cnxk/cnxk_tm.c b/drivers/net/cnxk/cnxk_tm.c
index 0ed6732dda..f2b05248ff 100644
--- a/drivers/net/cnxk/cnxk_tm.c
+++ b/drivers/net/cnxk/cnxk_tm.c
@@ -309,6 +309,7 @@ cnxk_nix_tm_shaper_profile_add(struct rte_eth_dev *eth_dev, uint32_t id,
 	if (rc) {
 		error->type = roc_nix_tm_err_to_rte_err(rc);
 		error->message = roc_error_msg_get(rc);
+		rte_free(profile);
 	}
 
 	return rc;
@@ -395,6 +396,7 @@ cnxk_nix_tm_node_add(struct rte_eth_dev *eth_dev, uint32_t node_id,
 	if (rc < 0) {
 		error->type = roc_nix_tm_err_to_rte_err(rc);
 		error->message = roc_error_msg_get(rc);
+		rte_free(node);
 		return rc;
 	}
 	error->type = RTE_TM_ERROR_TYPE_NONE;
-- 
2.34.1


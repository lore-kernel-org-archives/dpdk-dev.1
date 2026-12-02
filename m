Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330A3606A323
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 03:09:12 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5D672402D9;
	Wed,  2 Dec 2026 04:09:10 +0100 (CET)
Received: from out28-77.mail.aliyun.com (out28-77.mail.aliyun.com
 [115.124.28.77])
 by mails.dpdk.org (Postfix) with ESMTPS id 03751402D5;
 Wed,  2 Dec 2026 04:09:07 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.2518026|-1; CH=green; DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.0140543-0.00222843-0.983717;
 FP=11695521528735655552|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033037034254; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=5; RT=5; SR=0; TI=SMTPD_---.kEgSfOa_1796180944; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kEgSfOa_1796180944 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 02 Dec 2026 11:09:04 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>, stable@dpdk.org,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v1 1/1] net/nbl: fix Leonis resource ops cleanup
Date: Wed,  2 Dec 2026 11:08:50 +0800
Message-ID: <20261202030850.3752252-2-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202030850.3752252-1-dimon.zhao@nebula-matrix.com>
References: <20261202030850.3752252-1-dimon.zhao@nebula-matrix.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Leonis resource ops table is allocated with calloc(). If Tx/Rx ops
setup fails, the error path releases the table with rte_free().

Free the table with free() and clear the pointer on setup failure.

Fixes: c2d6a1b7a491 ("net/nbl: add resource layer")
Cc: stable@dpdk.org
Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.c b/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.c
index 5d40d4f..6f06943 100644
--- a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.c
+++ b/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.c
@@ -151,7 +151,8 @@ static int nbl_res_setup_ops(struct nbl_resource_ops_tbl **res_ops_tbl,
 	return ret;
 
 set_ops_failed:
-	rte_free(*res_ops_tbl);
+	free(*res_ops_tbl);
+	*res_ops_tbl = NULL;
 	return ret;
 }
 
-- 
2.53.0


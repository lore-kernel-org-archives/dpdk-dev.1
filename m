Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C72606A338
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 01:49:45 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E3A5340247;
	Wed, 16 Dec 2026 02:49:36 +0100 (CET)
Received: from out28-51.mail.aliyun.com (out28-51.mail.aliyun.com
 [115.124.28.51])
 by mails.dpdk.org (Postfix) with ESMTPS id E54D340041;
 Wed, 16 Dec 2026 02:49:32 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.1607143|-1; CH=green; DM=|CONTINUE|false|;
 DS=CONTINUE|ham_social|0.0229817-0.00903893-0.967979;
 FP=11706116075674025604|2|2|2|0|-1|-1|-1;
 HT=maildocker-contentspam033037034184; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=5; RT=5; SR=0; TI=SMTPD_---.kOsLa.b_1797385766; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kOsLa.b_1797385766 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 16 Dec 2026 09:49:26 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>, stable@dpdk.org,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v2 1/1] net/nbl: fix mailbox leak on channel setup failure
Date: Wed, 16 Dec 2026 09:49:16 +0800
Message-ID: <20261216014916.1651098-2-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216014916.1651098-1-dimon.zhao@nebula-matrix.com>
References: <20261215021958.866961-2-dimon.zhao@nebula-matrix.com>
 <20261216014916.1651098-1-dimon.zhao@nebula-matrix.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If state bitmap initialization fails, channel setup frees the
channel manager but leaks the allocated mailbox information.

Free the mailbox on the bitmap initialization failure path.

Fixes: a1c5ffa13b2c ("net/nbl: add channel layer")
Cc: stable@dpdk.org
Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/nbl_hw/nbl_channel.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/nbl/nbl_hw/nbl_channel.c b/drivers/net/nbl/nbl_hw/nbl_channel.c
index 52ad71c83..c08269ff3 100644
--- a/drivers/net/nbl/nbl_hw/nbl_channel.c
+++ b/drivers/net/nbl/nbl_hw/nbl_channel.c
@@ -954,6 +954,7 @@ static int nbl_chan_setup_chan_mgt(struct nbl_adapter *adapter,
 	return 0;
 
 state_bitmap_init_fail:
+	rte_free(mailbox);
 alloc_mailbox_fail:
 	rte_free(*chan_mgt_leonis);
 alloc_channel_mgt_leonis_fail:
-- 
2.53.0


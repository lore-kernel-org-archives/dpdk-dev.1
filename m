Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C088E606A334
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 02:20:16 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id DB85640116;
	Tue, 15 Dec 2026 03:20:14 +0100 (CET)
Received: from out28-197.mail.aliyun.com (out28-197.mail.aliyun.com
 [115.124.28.197])
 by mails.dpdk.org (Postfix) with ESMTPS id 41475400FD
 for <dev@dpdk.org>; Tue, 15 Dec 2026 03:20:12 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.3237501|-1; CH=green; DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.273666-0.00270144-0.723632;
 FP=12136869233553452708|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033037033194; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=2; RT=2; SR=0; TI=SMTPD_---.kO21Nsi_1797301201; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kO21Nsi_1797301201 cluster:ay29) by smtp.aliyun-inc.com;
 Tue, 15 Dec 2026 10:20:09 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Subject: [PATCH v1 0/2] net/nbl: fix Leonis Rx startup and mailbox cleanup
Date: Tue, 15 Dec 2026 10:19:56 +0800
Message-ID: <20261215021958.866961-1-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix two issues in the Leonis driver. Correct the wrap-bit position in
the existing Rx doorbell encoding during queue startup. Free the mailbox
allocation when channel state bitmap initialization fails.

Both fixes apply independently to the existing Leonis driver and are
tagged for stable backporting.

Dimon Zhao (2):
  net/nbl: fix Rx doorbell tail encoding
  net/nbl: fix mailbox leak on channel setup failure

 drivers/net/nbl/nbl_hw/nbl_channel.c | 1 +
 drivers/net/nbl/nbl_hw/nbl_txrx.c    | 8 +++++---
 2 files changed, 6 insertions(+), 3 deletions(-)


base-commit: 942c458c5cdc937287a180c9a0daa3694ca0da62
-- 
2.53.0


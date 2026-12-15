Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85C7606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 03:50:19 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 5E5FC40116;
	Tue, 15 Dec 2026 04:50:18 +0100 (CET)
Received: from out28-100.mail.aliyun.com (out28-100.mail.aliyun.com
 [115.124.28.100])
 by mails.dpdk.org (Postfix) with ESMTPS id DA7EA400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 04:50:15 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.5161918|-1; CH=green; DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.0287304-0.00268823-0.968581;
 FP=2324998733129330628|0|0|0|0|-1|-1|-1; HT=maildocker-contentspam033068002237;
 MF=dimon.zhao@nebula-matrix.com; NM=1; PH=DS; RN=2; RT=2; SR=0;
 TI=SMTPD_---.kO82qTl_1797306609; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kO82qTl_1797306609 cluster:ay29) by smtp.aliyun-inc.com;
 Tue, 15 Dec 2026 11:50:11 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Subject: [PATCH v1 0/2] net/nbl: update Leonis mailbox and doorbell
 notifications
Date: Tue, 15 Dec 2026 11:49:59 +0800
Message-ID: <20261215035002.930103-1-dimon.zhao@nebula-matrix.com>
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

Update two hardware interaction paths in the Leonis PMD. Flush posted
mailbox writes by reading back the register just written. Include the
producer index and wrap flag in the Tx doorbell and notify hardware
after each Rx refill batch.

Packet transmission and reception with the doorbell changes were
previously verified on physical Leonis hardware.

Dimon Zhao (2):
  net/nbl: flush Leonis mailbox writes with readback
  net/nbl: update Leonis Tx and Rx doorbell notifications

 drivers/net/nbl/nbl_dev/nbl_dev.c              |  4 ++--
 .../nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c  |  3 ++-
 .../nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.h  |  1 -
 drivers/net/nbl/nbl_hw/nbl_txrx.c              | 18 +++++++++++++++++-
 drivers/net/nbl/nbl_include/nbl_include.h      |  1 +
 5 files changed, 22 insertions(+), 5 deletions(-)


base-commit: 942c458c5cdc937287a180c9a0daa3694ca0da62
-- 
2.53.0


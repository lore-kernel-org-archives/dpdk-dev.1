Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B12F606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 03:05:13 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D8A0440253;
	Wed, 16 Dec 2026 04:05:00 +0100 (CET)
Received: from out28-170.mail.aliyun.com (out28-170.mail.aliyun.com
 [115.124.28.170])
 by mails.dpdk.org (Postfix) with ESMTPS id 71C3240249
 for <dev@dpdk.org>; Wed, 16 Dec 2026 04:04:57 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.4282078|-1; CH=green; DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.125578-0.00377348-0.870649;
 FP=9245757079164562118|0|0|0|0|-1|-1|-1; HT=maildocker-contentspam033068002237;
 MF=dimon.zhao@nebula-matrix.com; NM=1; PH=DS; RN=2; RT=2; SR=0;
 TI=SMTPD_---.kOuv6C1_1797390284; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kOuv6C1_1797390284 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 16 Dec 2026 11:04:51 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Subject: [PATCH v2 0/2] net/nbl: update Leonis mailbox writes and Rx startup
 encoding
Date: Wed, 16 Dec 2026 11:04:40 +0800
Message-ID: <20261216030442.1714097-1-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215035002.930103-2-dimon.zhao@nebula-matrix.com>
References: <20261215035002.930103-2-dimon.zhao@nebula-matrix.com>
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

Flush posted writes once per Leonis mailbox queue configuration
table. Keep the 400 us wait after the queue control update and the
original mailbox doorbell delays.

Place the Rx startup wrap flag in bit 15 of the tail field. Initial
provisioning leaves the producer index and wrap flag at zero, so
startup still writes the queue ID alone.

Tested on Leonis M18120 with firmware 1.5.19 (build 20261118).
The tests covered both PFs in coexistence mode, native PF1, and
a native VF from each PF. Native mailbox queue bring-up and reset
were exercised twice per configuration, with zero mailbox timeouts.

Changes in v2
- Flush the mailbox configuration writes once per table and retain
  the wait for queue state changes.
- Include the Rx startup tail encoding and explain the initial
  doorbell value.
- Keep Tx and Rx runtime doorbell notifications in the Draco
  datapath series.

Dimon Zhao (2):
  net/nbl: flush Leonis mailbox writes once per table
  net/nbl: align Leonis Rx startup tail encoding

 .../net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c  | 10 +++++++---
 drivers/net/nbl/nbl_hw/nbl_txrx.c                      |  8 +++++---
 2 files changed, 12 insertions(+), 6 deletions(-)


base-commit: c7639b8dd6000ef4609d8a0e38db9fafcb71a4ae
-- 
2.53.0


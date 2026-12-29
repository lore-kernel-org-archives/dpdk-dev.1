Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F7A606A330
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 08:06:42 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 78A06401F2;
	Tue, 29 Dec 2026 09:06:36 +0100 (CET)
Received: from out28-49.mail.aliyun.com (out28-49.mail.aliyun.com
 [115.124.28.49])
 by mails.dpdk.org (Postfix) with ESMTPS id 39F7F401CC
 for <dev@dpdk.org>; Tue, 29 Dec 2026 09:06:33 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.3641362|-1; CH=green; DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.00577249-0.00142364-0.992804;
 FP=16316210288892468865|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033037034254; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=2; RT=2; SR=0; TI=SMTPD_---.kYd9UHD_1798531575; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kYd9UHD_1798531575 cluster:ay29) by smtp.aliyun-inc.com;
 Tue, 29 Dec 2026 16:06:27 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Subject: [PATCH v1 0/1] net/nbl: fix xstats size handling
Date: Tue, 29 Dec 2026 16:06:12 +0800
Message-ID: <20261229080613.971056-1-dimon.zhao@nebula-matrix.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix xstats count queries and allow applications to provide more space
than required for xstat names and values.

Verified both PFs on Leonis and Draco hardware with NULL, undersized,
exact-sized and oversized arrays. The /ethdev/xstats telemetry command
returned the same count as both ethdev APIs.

Dimon Zhao (1):
  net/nbl: fix xstats size handling

 drivers/net/nbl/nbl_dev/nbl_dev.c | 72 +++++++++++--------------------
 1 file changed, 25 insertions(+), 47 deletions(-)

-- 
2.53.0


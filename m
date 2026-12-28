Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3F6606A31F
	for <dpdk-dev@archiver.kernel.org>; Mon, 28 Dec 2026 03:52:19 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 686CB401D7;
	Mon, 28 Dec 2026 04:52:12 +0100 (CET)
Received: from out28-77.mail.aliyun.com (out28-77.mail.aliyun.com
 [115.124.28.77])
 by mails.dpdk.org (Postfix) with ESMTPS id 9A4E7401C9
 for <dev@dpdk.org>; Mon, 28 Dec 2026 04:52:09 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.4434259|-1; CH=green; DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.0107302-0.00341732-0.985852;
 FP=7128303806913363616|3|2|3|0|-1|-1|-1; HT=maildocker-contentspam033037026024;
 MF=dimon.zhao@nebula-matrix.com; NM=1; PH=DS; RN=2; RT=2; SR=0;
 TI=SMTPD_---.kXPtIAB_1798429923; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kXPtIAB_1798429923 cluster:ay29) by smtp.aliyun-inc.com;
 Mon, 28 Dec 2026 11:52:04 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Subject: [PATCH v2 0/1] net/nbl: add Draco hardware xstats
Date: Mon, 28 Dec 2026 11:51:59 +0800
Message-ID: <20261228035201.50021-1-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228034648.46598-2-dimon.zhao@nebula-matrix.com>
References: <20261228034648.46598-2-dimon.zhao@nebula-matrix.com>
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

Expose Draco 64-bit Ethernet hardware counters through the xstats API.
Verified on Leonis and Draco hardware.

Dimon Zhao (1):
  net/nbl: add Draco hardware xstats

 doc/guides/rel_notes/release_27_03.rst |  3 +-
 drivers/net/nbl/nbl_dev/nbl_dev.c      | 15 +++++++--
 drivers/net/nbl/nbl_dev/nbl_dev.h      |  1 +
 drivers/net/nbl/nbl_hw/nbl_resource.c  | 46 ++++++++++++++++++++++++++
 4 files changed, 61 insertions(+), 4 deletions(-)

-- 
2.53.0


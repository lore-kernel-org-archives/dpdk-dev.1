Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACEA0606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 02:09:59 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A0263400FF;
	Tue, 29 Dec 2026 03:09:57 +0100 (CET)
Received: from out28-98.mail.aliyun.com (out28-98.mail.aliyun.com
 [115.124.28.98])
 by mails.dpdk.org (Postfix) with ESMTPS id 54C53400EC
 for <dev@dpdk.org>; Tue, 29 Dec 2026 03:09:54 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.2525753|-1; CH=green; DM=|CONTINUE|false|;
 DS=CONTINUE|ham_news_journal|0.0151561-0.00377782-0.981066;
 FP=16313676172164644065|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033037028158; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=2; RT=2; SR=0; TI=SMTPD_---.kY7BOeP_1798510190; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kY7BOeP_1798510190 cluster:ay29) by smtp.aliyun-inc.com;
 Tue, 29 Dec 2026 10:09:51 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Subject: [PATCH v3 0/1] net/nbl: add Draco hardware xstats
Date: Tue, 29 Dec 2026 10:09:15 +0800
Message-ID: <20261229020916.768389-1-dimon.zhao@nebula-matrix.com>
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

Expose 39 64-bit Ethernet counters on Draco through the xstats API.

Verified xstat names, Rx and Tx counts, and counter reset on both
PFs of Leonis and Draco hardware.

Changes in v3:
* Explain why the PMD skips the first 48 per-priority counters in
  the Draco GET_ETH_STATS reply.
* Use _tx and _rx in Draco xstat names to match Leonis.
* Set the counter offset before calling nbl_dev_common_start() and
  add it to the buffer count unconditionally when allocating storage.

Dimon Zhao (1):
  net/nbl: add Draco hardware xstats

 doc/guides/rel_notes/release_27_03.rst |  3 +-
 drivers/net/nbl/nbl_dev/nbl_dev.c      | 14 +++++++-
 drivers/net/nbl/nbl_dev/nbl_dev.h      |  1 +
 drivers/net/nbl/nbl_hw/nbl_resource.c  | 46 ++++++++++++++++++++++++++
 4 files changed, 62 insertions(+), 2 deletions(-)

-- 
2.53.0


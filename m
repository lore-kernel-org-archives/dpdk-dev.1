Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6E6606A326
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 01:49:37 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 14D3740051;
	Wed, 16 Dec 2026 02:49:36 +0100 (CET)
Received: from out28-74.mail.aliyun.com (out28-74.mail.aliyun.com
 [115.124.28.74])
 by mails.dpdk.org (Postfix) with ESMTPS id 8340040051
 for <dev@dpdk.org>; Wed, 16 Dec 2026 02:49:33 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.4537846|-1; CH=green; DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.214115-0.00104816-0.784836;
 FP=12278042678217816812|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033024159255; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=2; RT=2; SR=0; TI=SMTPD_---.kOsLZsP_1797385758; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kOsLZsP_1797385758 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 16 Dec 2026 09:49:26 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Subject: [PATCH v2 0/1] net/nbl: fix mailbox leak on channel setup failure
Date: Wed, 16 Dec 2026 09:49:15 +0800
Message-ID: <20261216014916.1651098-1-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215021958.866961-2-dimon.zhao@nebula-matrix.com>
References: <20261215021958.866961-2-dimon.zhao@nebula-matrix.com>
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

This revision sends the mailbox leak fix from the two-patch v1 series
as a standalone patch. If channel state bitmap initialization fails,
free the mailbox allocation before releasing the channel manager.

Dimon Zhao (1):
  net/nbl: fix mailbox leak on channel setup failure

 drivers/net/nbl/nbl_hw/nbl_channel.c | 1 +
 1 file changed, 1 insertion(+)


base-commit: c7639b8dd6000ef4609d8a0e38db9fafcb71a4ae
-- 
2.53.0


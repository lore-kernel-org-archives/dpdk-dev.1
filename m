Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0CC606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 02:51:21 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B1390402DA;
	Wed,  2 Dec 2026 03:51:19 +0100 (CET)
Received: from out28-52.mail.aliyun.com (out28-52.mail.aliyun.com
 [115.124.28.52])
 by mails.dpdk.org (Postfix) with ESMTPS id 1C534402DD
 for <dev@dpdk.org>; Wed,  2 Dec 2026 03:51:17 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.2090837|-1; CH=green; DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.0241435-0.000514873-0.975342;
 FP=16825402589785030372|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033032056217; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=2; RT=2; SR=0; TI=SMTPD_---.kEfSu5P_1796179852; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kEfSu5P_1796179852 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 02 Dec 2026 10:51:13 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Subject: [PATCH v1 0/1] net/nbl: fix Leonis Tx VLAN fallback header overlap
Date: Wed,  2 Dec 2026 10:50:49 +0800
Message-ID: <20261202025050.3738018-1-dimon.zhao@nebula-matrix.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch fixes a Tx VLAN fallback bug on Leonis. Headers for two
consecutive fallback packets can overlap, corrupting the EtherType and
VLAN fields of the first packet.

Dimon Zhao (1):
  net/nbl: fix Tx VLAN fallback header overlap

 drivers/net/nbl/nbl_hw/nbl_txrx.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

-- 
2.53.0


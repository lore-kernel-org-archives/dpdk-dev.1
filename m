Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A697606A33C
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 03:05:27 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 86D714029E;
	Wed, 23 Dec 2026 04:04:20 +0100 (CET)
Received: from out28-147.mail.aliyun.com (out28-147.mail.aliyun.com
 [115.124.28.147])
 by mails.dpdk.org (Postfix) with ESMTPS id BAF054021E
 for <dev@dpdk.org>; Wed, 23 Dec 2026 04:04:13 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07436359|-1; CH=green;
 DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.0175435-0.0131616-0.969295;
 FP=14877074062060718784|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033032056217; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=4; RT=4; SR=0; TI=SMTPD_---.kUACaqm_1797995048; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kUACaqm_1797995048 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 23 Dec 2026 11:04:08 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v7 07/12] net/nbl: add draco device layer
Date: Wed, 23 Dec 2026 11:03:50 +0800
Message-ID: <20261223030356.1763796-8-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223030356.1763796-1-dimon.zhao@nebula-matrix.com>
References: <20261126073430.3168813-1-dimon.zhao@nebula-matrix.com>
 <20261223030356.1763796-1-dimon.zhao@nebula-matrix.com>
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

Use common SNIC device lifecycle callbacks for leonis and draco.
Connect draco channel setup and teardown, mailbox interrupts,
MAC and multicast rules, statistics and link state initialization.

Reject draco PFs operating without kernel coexistence.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/nbl_dev/nbl_dev.c | 33 ++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/drivers/net/nbl/nbl_dev/nbl_dev.c b/drivers/net/nbl/nbl_dev/nbl_dev.c
index 85670a2970..babdaf426a 100644
--- a/drivers/net/nbl/nbl_dev/nbl_dev.c
+++ b/drivers/net/nbl/nbl_dev/nbl_dev.c
@@ -837,12 +837,21 @@ static int nbl_dev_teardown_chan_queue(struct nbl_adapter *adapter)
 	return ret;
 }
 
-static int nbl_dev_leonis_init(void *adapter)
+static int nbl_dev_snic_init(void *p)
 {
-	return nbl_dev_setup_chan_queue((struct nbl_adapter *)adapter);
+	struct nbl_adapter *adapter = (struct nbl_adapter *)p;
+	struct nbl_common_info *common = NBL_ADAPTER_TO_COMMON(adapter);
+
+	if (adapter->caps.product_type == NBL_DRACO_TYPE &&
+	    NBL_IS_NOT_COEXISTENCE(common) && !common->is_vf) {
+		NBL_LOG(ERR, "draco PF only supports coexistence");
+		return -ENOTSUP;
+	}
+
+	return nbl_dev_setup_chan_queue(adapter);
 }
 
-static void nbl_dev_leonis_uninit(void *adapter)
+static void nbl_dev_snic_uninit(void *adapter)
 {
 	nbl_dev_teardown_chan_queue((struct nbl_adapter *)adapter);
 }
@@ -959,7 +968,7 @@ static int nbl_dev_common_start(struct nbl_dev_mgt *dev_mgt)
 	return ret;
 }
 
-static int nbl_dev_leonis_start(void *p)
+static int nbl_dev_snic_start(void *p)
 {
 	struct nbl_adapter *adapter = (struct nbl_adapter *)p;
 	struct nbl_dev_mgt *dev_mgt = NBL_ADAPTER_TO_DEV_MGT(adapter);
@@ -977,7 +986,7 @@ static int nbl_dev_leonis_start(void *p)
 	return 0;
 }
 
-static void nbl_dev_leonis_stop(void *p)
+static void nbl_dev_snic_stop(void *p)
 {
 	struct nbl_adapter *adapter = (struct nbl_adapter *)p;
 	struct nbl_dev_mgt *dev_mgt = NBL_ADAPTER_TO_DEV_MGT(adapter);
@@ -1328,10 +1337,16 @@ int nbl_dev_start(void *p)
 
 const struct nbl_product_dev_ops nbl_product_dev_ops[NBL_PRODUCT_MAX] = {
 	[NBL_LEONIS_TYPE] = {
-		.dev_init	= nbl_dev_leonis_init,
-		.dev_uninit	= nbl_dev_leonis_uninit,
-		.dev_start	= nbl_dev_leonis_start,
-		.dev_stop	= nbl_dev_leonis_stop,
+		.dev_init	= nbl_dev_snic_init,
+		.dev_uninit	= nbl_dev_snic_uninit,
+		.dev_start	= nbl_dev_snic_start,
+		.dev_stop	= nbl_dev_snic_stop,
+	},
+	[NBL_DRACO_TYPE] = {
+		.dev_init	= nbl_dev_snic_init,
+		.dev_uninit	= nbl_dev_snic_uninit,
+		.dev_start	= nbl_dev_snic_start,
+		.dev_stop	= nbl_dev_snic_stop,
 	},
 };
 
-- 
2.53.0


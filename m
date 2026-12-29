Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B839606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 08:06:36 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 7C9A2401CC;
	Tue, 29 Dec 2026 09:06:35 +0100 (CET)
Received: from out28-52.mail.aliyun.com (out28-52.mail.aliyun.com
 [115.124.28.52])
 by mails.dpdk.org (Postfix) with ESMTPS id D260B400FF;
 Tue, 29 Dec 2026 09:06:32 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07443516|-1; CH=green;
 DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.0206569-0.000848689-0.978494;
 FP=14156781950448850112|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033045139068; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=5; RT=5; SR=0; TI=SMTPD_---.kYd9UU1_1798531587; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kYd9UU1_1798531587 cluster:ay29) by smtp.aliyun-inc.com;
 Tue, 29 Dec 2026 16:06:27 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>, stable@dpdk.org,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v1 1/1] net/nbl: fix xstats size handling
Date: Tue, 29 Dec 2026 16:06:13 +0800
Message-ID: <20261229080613.971056-2-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229080613.971056-1-dimon.zhao@nebula-matrix.com>
References: <20261229080613.971056-1-dimon.zhao@nebula-matrix.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A NULL query for xstat values returned zero for the driver, so
ethdev counted only basic statistics. This caused the telemetry
/ethdev/xstats command to allocate too few entries and fail when
retrieving the names.

Both callbacks also returned EINVAL when the space left after the
queue statistics exceeded the hardware counter count.

Return the required count for a NULL or undersized array. When the
array is large enough, fill only the available queue and hardware
statistics and return the number of entries written.

Fixes: 661c0ccf2512 ("net/nbl: support statistics")
Cc: stable@dpdk.org
Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/nbl_dev/nbl_dev.c | 72 +++++++++++--------------------
 1 file changed, 25 insertions(+), 47 deletions(-)

diff --git a/drivers/net/nbl/nbl_dev/nbl_dev.c b/drivers/net/nbl/nbl_dev/nbl_dev.c
index 73ae69362a..b4b055fbe8 100644
--- a/drivers/net/nbl/nbl_dev/nbl_dev.c
+++ b/drivers/net/nbl/nbl_dev/nbl_dev.c
@@ -661,11 +661,8 @@ int nbl_xstats_get(struct rte_eth_dev *eth_dev, struct rte_eth_xstat *xstats, un
 	struct nbl_dev_mgt *dev_mgt = NBL_ADAPTER_TO_DEV_MGT(adapter);
 	struct nbl_common_info *common = NBL_DEV_MGT_TO_COMMON(dev_mgt);
 	struct nbl_dispatch_ops *disp_ops = NBL_DEV_MGT_TO_DISP_OPS(dev_mgt);
-	int ret = 0;
-	u16 txrx_xstats_cnt = 0, hw_xstats_cnt = 0, xstats_cnt = 0, need_xstats_cnt = 0;
-
-	if (!xstats)
-		return 0;
+	int ret;
+	u16 txrx_xstats_cnt = 0, hw_xstats_cnt = 0, xstats_cnt = 0;
 
 	ret = disp_ops->get_txrx_xstats_cnt(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt), &txrx_xstats_cnt);
 	if (!common->is_vf)
@@ -674,29 +671,21 @@ int nbl_xstats_get(struct rte_eth_dev *eth_dev, struct rte_eth_xstat *xstats, un
 	if (ret)
 		return -EIO;
 
+	if (!xstats || limit < txrx_xstats_cnt + hw_xstats_cnt)
+		return txrx_xstats_cnt + hw_xstats_cnt;
+
 	if (txrx_xstats_cnt) {
-		if (limit <= txrx_xstats_cnt) {
-			need_xstats_cnt = limit;
-			ret = disp_ops->get_txrx_xstats(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
-							xstats, need_xstats_cnt, &xstats_cnt);
-			need_xstats_cnt = 0;
-		} else {
-			need_xstats_cnt = txrx_xstats_cnt;
-			ret = disp_ops->get_txrx_xstats(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
-							xstats, need_xstats_cnt, &xstats_cnt);
-			need_xstats_cnt = limit - txrx_xstats_cnt;
-		}
+		ret = disp_ops->get_txrx_xstats(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
+						xstats, txrx_xstats_cnt, &xstats_cnt);
+		if (ret)
+			return -EIO;
 	}
-	if (ret)
-		return -EIO;
 
-	if (hw_xstats_cnt && need_xstats_cnt) {
-		if (need_xstats_cnt > hw_xstats_cnt)
-			return -EINVAL;
-		ret |= nbl_dev_update_hw_xstats(dev_mgt, xstats, need_xstats_cnt, &xstats_cnt);
+	if (hw_xstats_cnt) {
+		ret = nbl_dev_update_hw_xstats(dev_mgt, xstats, hw_xstats_cnt, &xstats_cnt);
+		if (ret)
+			return -EIO;
 	}
-	if (ret)
-		return -EIO;
 
 	return xstats_cnt;
 }
@@ -709,8 +698,8 @@ int nbl_xstats_get_names(struct rte_eth_dev *eth_dev,
 	struct nbl_dev_mgt *dev_mgt = NBL_ADAPTER_TO_DEV_MGT(adapter);
 	struct nbl_common_info *common = NBL_DEV_MGT_TO_COMMON(dev_mgt);
 	struct nbl_dispatch_ops *disp_ops = NBL_DEV_MGT_TO_DISP_OPS(dev_mgt);
-	u16 txrx_xstats_cnt = 0, hw_xstats_cnt = 0, xstats_cnt = 0, need_xstats_cnt = 0;
-	int ret = 0;
+	u16 txrx_xstats_cnt = 0, hw_xstats_cnt = 0, xstats_cnt = 0;
+	int ret;
 
 	ret = disp_ops->get_txrx_xstats_cnt(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt), &txrx_xstats_cnt);
 	if (!common->is_vf)
@@ -719,33 +708,22 @@ int nbl_xstats_get_names(struct rte_eth_dev *eth_dev,
 	if (ret)
 		return -EIO;
 
-	if (!xstats_names)
+	if (!xstats_names || limit < txrx_xstats_cnt + hw_xstats_cnt)
 		return txrx_xstats_cnt + hw_xstats_cnt;
 
 	if (txrx_xstats_cnt) {
-		if (limit <= txrx_xstats_cnt) {
-			need_xstats_cnt = limit;
-			ret = disp_ops->get_txrx_xstats_names(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
-					xstats_names, need_xstats_cnt, &xstats_cnt);
-			need_xstats_cnt = 0;
-		} else {
-			need_xstats_cnt = txrx_xstats_cnt;
-			ret = disp_ops->get_txrx_xstats_names(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
-					xstats_names, need_xstats_cnt, &xstats_cnt);
-			need_xstats_cnt = limit - txrx_xstats_cnt;
-		}
+		ret = disp_ops->get_txrx_xstats_names(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
+						      xstats_names, txrx_xstats_cnt, &xstats_cnt);
+		if (ret)
+			return -EIO;
 	}
-	if (ret)
-		return -EIO;
 
-	if (hw_xstats_cnt && need_xstats_cnt) {
-		if (need_xstats_cnt > hw_xstats_cnt)
-			return -EINVAL;
-		ret |= disp_ops->get_hw_xstats_names(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
-						     xstats_names, need_xstats_cnt, &xstats_cnt);
+	if (hw_xstats_cnt) {
+		ret = disp_ops->get_hw_xstats_names(NBL_DEV_MGT_TO_DISP_PRIV(dev_mgt),
+						    xstats_names, hw_xstats_cnt, &xstats_cnt);
+		if (ret)
+			return -EIO;
 	}
-	if (ret)
-		return -EIO;
 
 	return xstats_cnt;
 }
-- 
2.53.0


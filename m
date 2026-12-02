Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F206606A329
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 11:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kaspersky.com header.i=@kaspersky.com header.a=rsa-sha256 header.s=mail202505 header.b=ayUsRe8U
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 603AC402D9;
	Wed,  2 Dec 2026 12:24:57 +0100 (CET)
Received: from mx15.kaspersky-labs.com (mx15.kaspersky-labs.com
 [46.165.235.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 76C6E402D5;
 Wed,  2 Dec 2026 12:24:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kaspersky.com;
 s=mail202505; t=1796210696;
 bh=lfPqhiHSb0JODVFH91eFmDZY+88Uu3ib7OrYeKOVkIk=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
 b=ayUsRe8UaQ4lzWZTI9+yKe2DWSmJongRWSUuNtaQEaH3STOj5T5ZzhioyZ3BrHCCF
 +BXi6YG1/YLPv7EEDUv8kfRb/1hWg43R+9vNEWvck/Eg0jOrHlCwusyxV9QvYHUegW
 ui+/UhQmEFGTjrJ9M7YlYzcgT9yNsgKLkdUW8i2CeBkSOU205HO12cMY7xl4WpFdrK
 BU2MP0j/o/YryyVMckcqmq9PsrnkQxtIyEch7D25WoQ6KhsvdIdP97HrMRh1m9/UkE
 A1B821U6Yy0rZ/xpwt77Q/LWPfsIXMzqyLmMvGDktxyca8Vjdpyj9yP2erZlDYpVp8
 ZMrH5vEmUxRiA==
Received: from relay15.kaspersky-labs.com (localhost [127.0.0.1])
 by relay15.kaspersky-labs.com (Postfix) with ESMTP id 22D72A082F;
 Wed,  2 Dec 2026 14:24:56 +0300 (MSK)
Received: from mail-hq2.kaspersky.com (unknown [91.103.66.202])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (Client CN "mail-hq2.kaspersky.com",
 Issuer "Kaspersky MailRelays CA G3" (verified OK))
 by mailhub15.kaspersky-labs.com (Postfix) with ESMTPS id 04D1FA0825;
 Wed,  2 Dec 2026 14:24:54 +0300 (MSK)
Received: from kotkov-o.avp.ru (10.16.105.25) by HQMAILSRV4.avp.ru
 (10.64.57.54) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 14:24:53 +0300
From: Oleg Kotkov <Oleg.Kotkov@kaspersky.com>
To: <dimon.zhao@nebula-matrix.com>, <leon.yu@nebula-matrix.com>,
 <sam.chen@nebula-matrix.com>
CC: <dev@dpdk.org>, Oleg Kotkov <Oleg.Kotkov@kaspersky.com>, <stable@dpdk.org>
Subject: [PATCH] net/nbl: fix late device data check in configure callback
Date: Wed, 2 Dec 2026 14:24:43 +0300
Message-ID: <20261202112444.2643835-1-Oleg.Kotkov@kaspersky.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: HQMAILSRV3.avp.ru (10.64.57.53) To HQMAILSRV4.avp.ru
 (10.64.57.54)
X-KSE-ServerInfo: HQMAILSRV4.avp.ru, 9
X-KSE-AntiSpam-Interceptor-Info: scan successful
X-KSE-AntiSpam-Version: 6.1.1, Database issued on: 12/02/2026 11:04:53
X-KSE-AntiSpam-Status: KAS_STATUS_NOT_DETECTED
X-KSE-AntiSpam-Method: none
X-KSE-AntiSpam-Rate: 0
X-KSE-AntiSpam-Info: Lua profiles 208044 [Dec 02 2026]
X-KSE-AntiSpam-Info: Version: 6.1.1.27
X-KSE-AntiSpam-Info: Envelope from: Oleg.Kotkov@kaspersky.com
X-KSE-AntiSpam-Info: LuaCore: 137 0.3.137
 b38bf689564ab3736c649271a1585df5cebd87d6
X-KSE-AntiSpam-Info: {date_rfc_vio_soft_silent}
X-KSE-AntiSpam-Info: {Tracking_cluster_exceptions}
X-KSE-AntiSpam-Info: {Tracking_real_kaspersky_domains}
X-KSE-AntiSpam-Info: {Tracking_black_eng_exceptions}
X-KSE-AntiSpam-Info: {Tracking_from_domain_doesnt_match_to}
X-KSE-AntiSpam-Info: kotkov-o.avp.ru:7.1.1,5.0.1; kaspersky.com:7.1.1,5.0.1;
 127.0.0.199:7.1.2; d41d8cd98f00b204e9800998ecf8427e.com:7.1.1
X-KSE-AntiSpam-Info: {Tracking_white_helo}
X-KSE-AntiSpam-Info: {Tracking_black_eng_exceptions_lk}
X-KSE-AntiSpam-Info: FromAlignment: s
X-KSE-AntiSpam-Info: Rate: 0
X-KSE-AntiSpam-Info: Status: not_detected
X-KSE-AntiSpam-Info: Method: none
X-KSE-Antiphishing-Info: Clean
X-KSE-Antiphishing-ScanningType: Deterministic
X-KSE-Antiphishing-Method: None
X-KSE-Antiphishing-Bases: 12/02/2026 11:07:00
X-KSE-AttachmentFiltering-Interceptor-Info: no applicable attachment filtering
 rules found
X-KSE-Antivirus-Interceptor-Info: scan successful
X-KSE-Antivirus-Info: Clean, bases: 12/2/2026 9:35:00 AM
X-KSE-BulkMessagesFiltering-Scan-Result: InTheLimit
X-KSE-AttachmentFiltering-Interceptor-Info: no applicable attachment filtering
 rules found
X-KSE-BulkMessagesFiltering-Scan-Result: InTheLimit
X-KSMG-AntiPhishing: NotDetected
X-KSMG-AntiSpam-Interceptor-Info: not scanned
X-KSMG-AntiSpam-Status: not scanned, disabled by settings
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 3.1.0.9599,
 bases: 2026/12/02 05:45:00 #29019544
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 52
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nbl_dev_configure() reads eth_dev->data->dev_private before checking
whether eth_dev->data is NULL. Move the adapter lookup after the check
so the callback can return -EINVAL when device data is missing.

Fixes: 93b38df5a2ec ("net/nbl: support basic configuration")
Cc: stable@dpdk.org

Signed-off-by: Oleg Kotkov <Oleg.Kotkov@kaspersky.com>
---
When backporting to 25.11, also move the rx_mq_mode read below the
device data check.

 drivers/net/nbl/nbl_dev/nbl_dev.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/nbl/nbl_dev/nbl_dev.c b/drivers/net/nbl/nbl_dev/nbl_dev.c
index d28eea082f..1ab38efa81 100644
--- a/drivers/net/nbl/nbl_dev/nbl_dev.c
+++ b/drivers/net/nbl/nbl_dev/nbl_dev.c
@@ -13,11 +13,16 @@ static int nbl_dev_port_configure(struct nbl_adapter *adapter)
 
 int nbl_dev_configure(struct rte_eth_dev *eth_dev)
 {
-	struct rte_eth_dev_data *dev_data = eth_dev->data;
-	struct nbl_adapter *adapter = ETH_DEV_TO_NBL_DEV_PF_PRIV(eth_dev);
+	struct rte_eth_dev_data *dev_data;
+	struct nbl_adapter *adapter;
 	int ret;
 
-	if (dev_data == NULL || adapter == NULL)
+	dev_data = eth_dev->data;
+	if (dev_data == NULL)
+		return -EINVAL;
+
+	adapter = ETH_DEV_TO_NBL_DEV_PF_PRIV(eth_dev);
+	if (adapter == NULL)
 		return -EINVAL;
 
 	NBL_LOG(DEBUG, "Begin to configure the device, state: %d", adapter->state);
-- 
2.43.0


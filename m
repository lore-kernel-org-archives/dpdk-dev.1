Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF4A606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 10:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaspersky.com header.i=@kaspersky.com header.a=rsa-sha256 header.s=mail202505 header.b=p+d9NSJP
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4CAC0402D9;
	Wed,  2 Dec 2026 11:32:40 +0100 (CET)
Received: from mx15.kaspersky-labs.com (mx15.kaspersky-labs.com
 [46.165.235.169])
 by mails.dpdk.org (Postfix) with ESMTPS id DD062402D5;
 Wed,  2 Dec 2026 11:32:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kaspersky.com;
 s=mail202505; t=1796207558;
 bh=ifot2SLqdXk+Qca5zxpbBIm9K5o/08KqcacWcuKPR/E=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
 b=p+d9NSJP+PPlQ7Qj9x95hFwnc0i2BustmRRhNMILdjEHdY3qZdUGQsUOZ9I+0I7ZH
 1ZDqmZFsby33GKeli4zYQ+4oONDHCrGfJ0qMk8adyszHQaslfo3JFuG315P46gWZKS
 1xXX79hxcXnqqnZU5NZyraB/YRVY3c5q+pAQbUYc9lXygCqcnaL3fA91dBwEDuzCjz
 UIRWp6okae/Yma1h8qnuRf8jGl4ra0Syht/4nLbAZzRmaU24aTTdKk3s2bJfQtn1xX
 moS1duYyTtG0lxvzNxff0SiKK2af9kmms9Ubo2vvL1ZIIzstrvcsZgZ1B4XlV4IMw0
 Ykae3nuRWNHGw==
Received: from relay15.kaspersky-labs.com (localhost [127.0.0.1])
 by relay15.kaspersky-labs.com (Postfix) with ESMTP id 9919BAE3F0;
 Wed,  2 Dec 2026 13:32:38 +0300 (MSK)
Received: from mail-hq2.kaspersky.com (unknown [91.103.66.202])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (Client CN "mail-hq2.kaspersky.com",
 Issuer "Kaspersky MailRelays CA G3" (verified OK))
 by mailhub15.kaspersky-labs.com (Postfix) with ESMTPS id 69571AC673;
 Wed,  2 Dec 2026 13:32:37 +0300 (MSK)
Received: from kotkov-o.avp.ru (10.16.105.25) by HQMAILSRV4.avp.ru
 (10.64.57.54) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 13:32:37 +0300
From: Oleg Kotkov <Oleg.Kotkov@kaspersky.com>
To: <han.chengfei@zte.com.cn>, <ran.ming@zte.com.cn>
CC: <dev@dpdk.org>, Oleg Kotkov <Oleg.Kotkov@kaspersky.com>, <stable@dpdk.org>
Subject: [PATCH] crypto/zsda: fix null dereference on device creation failure
Date: Wed, 2 Dec 2026 13:32:10 +0300
Message-ID: <20261202103210.2581142-1-Oleg.Kotkov@kaspersky.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: HQMAILSRV4.avp.ru (10.64.57.54) To HQMAILSRV4.avp.ru
 (10.64.57.54)
X-KSE-ServerInfo: HQMAILSRV4.avp.ru, 9
X-KSE-AntiSpam-Interceptor-Info: scan successful
X-KSE-AntiSpam-Version: 6.1.1, Database issued on: 12/02/2026 10:20:43
X-KSE-AntiSpam-Status: KAS_STATUS_NOT_DETECTED
X-KSE-AntiSpam-Method: none
X-KSE-AntiSpam-Rate: 0
X-KSE-AntiSpam-Info: Lua profiles 208043 [Dec 02 2026]
X-KSE-AntiSpam-Info: Version: 6.1.1.27
X-KSE-AntiSpam-Info: Envelope from: Oleg.Kotkov@kaspersky.com
X-KSE-AntiSpam-Info: LuaCore: 137 0.3.137
 b38bf689564ab3736c649271a1585df5cebd87d6
X-KSE-AntiSpam-Info: {diag_burst_silent}
X-KSE-AntiSpam-Info: {date_rfc_vio_soft_silent}
X-KSE-AntiSpam-Info: {Tracking_cluster_exceptions}
X-KSE-AntiSpam-Info: {Tracking_real_kaspersky_domains}
X-KSE-AntiSpam-Info: {Tracking_black_eng_exceptions}
X-KSE-AntiSpam-Info: {Tracking_from_domain_doesnt_match_to}
X-KSE-AntiSpam-Info: kotkov-o.avp.ru:5.0.1,7.1.1;
 d41d8cd98f00b204e9800998ecf8427e.com:7.1.1; kaspersky.com:5.0.1,7.1.1;
 127.0.0.199:7.1.2
X-KSE-AntiSpam-Info: {Tracking_white_helo}
X-KSE-AntiSpam-Info: {Tracking_black_eng_exceptions_lk}
X-KSE-AntiSpam-Info: FromAlignment: s
X-KSE-AntiSpam-Info: Rate: 0
X-KSE-AntiSpam-Info: Status: not_detected
X-KSE-AntiSpam-Info: Method: none
X-KSE-Antiphishing-Info: Clean
X-KSE-Antiphishing-ScanningType: Deterministic
X-KSE-Antiphishing-Method: None
X-KSE-Antiphishing-Bases: 12/02/2026 10:22:00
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If rte_cryptodev_pmd_create() returns NULL, the error path passes that
pointer to rte_cryptodev_pmd_destroy(). The destroy function dereferences
it, which can crash the primary process during PCI probe.

Skip device destruction when creation fails. Only destroy the device if
the subsequent reservation of the capabilities memzone fails.

Fixes: 1ae3a7d97b67 ("crypto/zsda: add skeleton")
Cc: stable@dpdk.org

Signed-off-by: Oleg Kotkov <Oleg.Kotkov@kaspersky.com>
---
 drivers/crypto/zsda/zsda_crypto_pmd.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/zsda/zsda_crypto_pmd.c b/drivers/crypto/zsda/zsda_crypto_pmd.c
index 181e19f9f2..5ff5c1b716 100644
--- a/drivers/crypto/zsda/zsda_crypto_pmd.c
+++ b/drivers/crypto/zsda/zsda_crypto_pmd.c
@@ -286,7 +286,7 @@ zsda_crypto_dev_create(struct zsda_pci_device *zsda_pci_dev)
 
 	if (cryptodev == NULL) {
 		ZSDA_LOG(ERR, "Failed! rte_cryptodev_pmd_create");
-		goto error;
+		goto cryptodev_create_error;
 	}
 
 	dev_info->crypto_rte_dev.name = cryptodev->data->name;
@@ -319,7 +319,7 @@ zsda_crypto_dev_create(struct zsda_pci_device *zsda_pci_dev)
 
 	if (crypto_dev_priv->capa_mz == NULL) {
 		ZSDA_LOG(ERR, "Failed! crypto_dev_priv->capa_mz");
-		goto error;
+		goto capa_mz_error;
 	}
 
 	memcpy(crypto_dev_priv->capa_mz->addr, capabilities, capa_size);
@@ -329,9 +329,10 @@ zsda_crypto_dev_create(struct zsda_pci_device *zsda_pci_dev)
 
 	return ZSDA_SUCCESS;
 
-error:
-
+capa_mz_error:
 	rte_cryptodev_pmd_destroy(cryptodev);
+
+cryptodev_create_error:
 	memset(&dev_info->crypto_rte_dev, 0, sizeof(dev_info->crypto_rte_dev));
 
 	return -EFAULT;
-- 
2.43.0


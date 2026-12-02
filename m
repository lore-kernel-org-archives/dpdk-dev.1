Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C73606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 14:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaspersky.com header.i=@kaspersky.com header.a=rsa-sha256 header.s=mail202505 header.b=S5b+LJNi
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id ADF06402DD;
	Wed,  2 Dec 2026 15:08:35 +0100 (CET)
Received: from mx16.kaspersky-labs.com (mx16.kaspersky-labs.com [5.79.125.27])
 by mails.dpdk.org (Postfix) with ESMTPS id A0974402D5;
 Wed,  2 Dec 2026 15:08:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kaspersky.com;
 s=mail202505; t=1796220514;
 bh=zu7GCSo96iZNhb9isBIzAef/wBbie46sZ70eZ+ywQrg=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
 b=S5b+LJNiUrxIhFpup1p2WQpMxVe34d/TAlPjn1RhS2e//spQZDn45yG6qsMx81RJT
 v97J0AIhNcosceLIdt+E5NQrgmF787nZY1q9W7VNNsgaSpM3tV7664LFOvV2zfYtG6
 PGGlple5LPce/9ocKH3LaRn+R8sMP8h8sHCdKJRHZ8igqofJENcyLShFXEli/BDFaL
 754FTbdRLDwO0lQ3BvV+EpPUQ77VQu9N2nee03cGLus9bXgMnVSZ8fT9c5sYXKKE7G
 VeBFt38VhlFtzFSkrjJI8sGFS5QDH4zEIEN9/vGbE+/gL7KhgBvPFO4y09iH5UXaTH
 50yPBnOUYnn1g==
Received: from relay16.kaspersky-labs.com (localhost [127.0.0.1])
 by relay16.kaspersky-labs.com (Postfix) with ESMTP id 1DD02C027B7;
 Wed,  2 Dec 2026 17:08:34 +0300 (MSK)
Received: from mail-hq2.kaspersky.com (unknown [91.103.66.202])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (Client CN "mail-hq2.kaspersky.com",
 Issuer "Kaspersky MailRelays CA G3" (verified OK))
 by mailhub16.kaspersky-labs.com (Postfix) with ESMTPS id 75333C01DE7;
 Wed,  2 Dec 2026 17:08:33 +0300 (MSK)
Received: from kotkov-o.avp.ru (10.16.105.25) by HQMAILSRV4.avp.ru
 (10.64.57.54) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 17:08:32 +0300
From: Oleg Kotkov <Oleg.Kotkov@kaspersky.com>
To: <gakhil@marvell.com>
CC: <dev@dpdk.org>, Oleg Kotkov <Oleg.Kotkov@kaspersky.com>, <stable@dpdk.org>
Subject: [PATCH] app/compress-perf: fix late null check in verify loop
Date: Wed, 2 Dec 2026 17:08:05 +0300
Message-ID: <20261202140805.3069105-1-Oleg.Kotkov@kaspersky.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: HQMAILSRV1.avp.ru (10.64.57.51) To HQMAILSRV4.avp.ru
 (10.64.57.54)
X-KSE-ServerInfo: HQMAILSRV4.avp.ru, 9
X-KSE-AntiSpam-Interceptor-Info: scan successful
X-KSE-AntiSpam-Version: 6.1.1, Database issued on: 12/02/2026 13:57:27
X-KSE-AntiSpam-Status: KAS_STATUS_NOT_DETECTED
X-KSE-AntiSpam-Method: none
X-KSE-AntiSpam-Rate: 0
X-KSE-AntiSpam-Info: Lua profiles 208061 [Dec 02 2026]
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
X-KSE-AntiSpam-Info: 127.0.0.199:7.1.2; kaspersky.com:7.1.1,5.0.1;
 d41d8cd98f00b204e9800998ecf8427e.com:7.1.1; kotkov-o.avp.ru:7.1.1,5.0.1
X-KSE-AntiSpam-Info: {Tracking_white_helo}
X-KSE-AntiSpam-Info: {Tracking_black_eng_exceptions_lk}
X-KSE-AntiSpam-Info: FromAlignment: s
X-KSE-AntiSpam-Info: Rate: 0
X-KSE-AntiSpam-Info: Status: not_detected
X-KSE-AntiSpam-Info: Method: none
X-KSE-Antiphishing-Info: Clean
X-KSE-Antiphishing-ScanningType: Deterministic
X-KSE-Antiphishing-Method: None
X-KSE-Antiphishing-Bases: 12/02/2026 14:00:00
X-KSE-AttachmentFiltering-Interceptor-Info: no applicable attachment filtering
 rules found
X-KSE-Antivirus-Interceptor-Info: scan successful
X-KSE-Antivirus-Info: Clean, bases: 12/2/2026 1:16:00 PM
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

main_loop() reads test_data->window_sz before checking whether test_data
is NULL. Move the window size calculation after the check.

Fixes: 568815516e88 ("app/compress-perf: support dictionaries and PDCP checksum")
Cc: stable@dpdk.org

Signed-off-by: Oleg Kotkov <Oleg.Kotkov@kaspersky.com>
---
 app/test-compress-perf/comp_perf_test_verify.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/app/test-compress-perf/comp_perf_test_verify.c b/app/test-compress-perf/comp_perf_test_verify.c
index 66425d7e3c..353743d145 100644
--- a/app/test-compress-perf/comp_perf_test_verify.c
+++ b/app/test-compress-perf/comp_perf_test_verify.c
@@ -65,7 +65,7 @@ main_loop(struct cperf_verify_ctx *ctx, enum rte_comp_xform_type type)
 	int allocated = 0;
 	uint32_t out_seg_sz;
 	uint8_t dict[MAX_DICT_SIZE] = {0};
-	uint16_t window_size = (1ULL << test_data->window_sz);
+	uint16_t window_size;
 	uint8_t *udc_header = NULL;
 
 	if (test_data == NULL || !test_data->burst_sz) {
@@ -74,6 +74,8 @@ main_loop(struct cperf_verify_ctx *ctx, enum rte_comp_xform_type type)
 		return -1;
 	}
 
+	window_size = (1ULL << test_data->window_sz);
+
 	if (test_data->dictionary_data) {
 		if (test_data->dictionary_data_sz >= window_size) {
 			memcpy(dict,
-- 
2.43.0


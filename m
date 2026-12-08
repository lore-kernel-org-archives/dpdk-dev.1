Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB42606A32D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tF7UXPWH
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 889CC42EE3;
	Wed,  9 Dec 2026 00:05:16 +0100 (CET)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com
 [209.85.214.182])
 by mails.dpdk.org (Postfix) with ESMTPS id 4104042ED9
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:14 +0100 (CET)
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f0918f9e6cso1570485ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771113;
 x=1797375913; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=guZ8S4azmX4NrZUpbSMHrMvCp0ZPWqAiivaQCxy68pQ=;
 b=tF7UXPWHxHi18U7lw/OP823vTZH3xFfuZugoFaoUkVCQ4gX+z2TODcg6GcAqp/WlJM
 5LUo3ZuGV3Fn4KyWlFYCCdd/gt9fHWRmA6H+Uns9K6G80M5rTXZydBZRI3ALn5stn3Pa
 yGq6ssRb4N9h7RzB9tRfgnkXJ9MfRQAW/wAF6X8koygUOHNdg5JIwZlztRr3W5/NPPYL
 uCDhVmcUkci4B/8Vy85rZvqinVCq3fwD6cj/1kdiHWPjd0zn7VCBGpFcL0XVZabn0Jw0
 ygjEiyUKPqA5uLZzubNiy3DWoXUr2riZFamfnVBxWwpPgyD0d8LC07F1uoAhyEhfj/l/
 H4aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771113; x=1797375913;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=guZ8S4azmX4NrZUpbSMHrMvCp0ZPWqAiivaQCxy68pQ=;
 b=2g2tMVtb46EOW3OSjx3SjXI9xGkvsJ6EjqDdwfVb+RMqWewKE1r7N+PfNTsOyJ7mk6
 WWG19Kk0XaAFce6DkolMeWEF+rGpGuOPZY5VttO4bpzBr34Rk5V6hPJp3NG44V84t+xw
 bthgiqMSjO8E73TcsIFMalmrYHisjKDcJvS7tlnN3NEYM18THMe2u1cYtkcEMukbyAh8
 TxsFmLANZq9moXH4jvsaSvHF2jUmBNQ1Q+Rx3rii5ZewhcSGWW/d5stiAdHpmdRQC6pJ
 0S3/XHWaGScs4Q5/ur/2PRqQFncnEZvU8AuI3whlPGl0j13up9n8b+Ar/S1Cx0ENdE4k
 5LZg==
X-Gm-Message-State: AB4q+uEXbhk8nOP87ZRA77DWf2GLlBdBjS2JgZjCEXz5rRGWfewTKJzE
 jYoNRO2T1bq01MNXR+X71ZqJpzu+V3TVUJTp6xA0p7VxL+LFmiQToRPgvC1H0O3j66wcJJ3/szZ
 leukwCXU=
X-Gm-Gg: AZFdTZfeU9oETkfAHjWN55MHSZ5RtI2tTImk7mwpWXc2nLeZcjN5s/O6CbjRamJ2bJQ
 COAR33T81qqowRc9vP6Z4BtLvnej/KW1QW0SjP8UnvnHT23bLyZ8a7/f7kq7sIvmeDoOXc8+EbB
 0YP2c6BBuc2uKxWcAjst5VUA1IuVq/E/vDU1YqaCaxOBZNl7aEAZxmYgz95zBDAzwyCmke0+106
 /fFewnahk5+BVC6gJ7AXuLrKMNW8PfiraTvO2ROgCUUg4ZDCBX7fXyx8xzIsqgVn1w7zEFKDium
 Yvogx/VB1+sH1iEt/d+PQx9Qbl+age8huFwI+44bhXTxl0eOqWAzmXa2y6lw3rbJs2e0FxKHUl0
 NiqvaQgfuwbirfOwJxcLmapnkSwzkwcYxY2vYwKRKjeWwpdIzSnF5u1Ut+UbYmItmFl2p+DFD8y
 0Ye51Gr+TDGPsdXWcryr+SUmMRoWt98+etkWdezxSDewWPaM+s9akaPQtjfhM/Hca4/GQKAmXPR
 RsrgF7+/VL9BBluJxqqVf5FBcooSUzqTtQXQ6PWP/tElRecz709U9pGSwtIpbUqMf8C7xgVz8hG
 mLfJpoC/pMxdTGvQQMFng15u7i4jlYyFnfq46uR5+zDea8YSbuTGKkPLTN+bKtiLoSER
X-Received: by 2002:a17:902:ccc8:b0:2df:a4d8:57ad with SMTP id
 d9443c01a7336-2f42c57f6ffmr6714385ad.72.1796771112806; 
 Tue, 08 Dec 2026 15:05:12 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.05.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:05:11 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Jerin Jacob <jerinj@marvell.com>
Subject: [PATCH v6 59/68] event/octeontx: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:43 -0800
Message-ID: <20261208230338.1352062-60-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208230338.1352062-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261208230338.1352062-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ssovf_parsekv() open coded the errno, end pointer and range checks, and
the value it parsed was only ever used as a boolean.

Use rte_kvargs_handle_bool() and make the flag a bool to match. The
documented "=1" form still works, and the usual spellings such as "on"
and "true" are now accepted as well.

The boolean uses rte_kvargs_process_opt(), so that a bare key with no
value enables the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/event/octeontx/ssovf_evdev.c | 25 ++++---------------------
 1 file changed, 4 insertions(+), 21 deletions(-)

diff --git a/drivers/event/octeontx/ssovf_evdev.c b/drivers/event/octeontx/ssovf_evdev.c
index 957fcab04e..4a56d91bf2 100644
--- a/drivers/event/octeontx/ssovf_evdev.c
+++ b/drivers/event/octeontx/ssovf_evdev.c
@@ -3,6 +3,7 @@
  */
 
 #include <inttypes.h>
+#include <stdbool.h>
 #include <stdlib.h>
 
 #include <rte_common.h>
@@ -23,7 +24,7 @@
 #include "timvf_evdev.h"
 #include "otx_cryptodev_hw_access.h"
 
-static uint8_t timvf_enable_stats;
+static bool timvf_enable_stats;
 
 RTE_LOG_REGISTER_DEFAULT(otx_logtype_ssovf, NOTICE);
 
@@ -716,24 +717,6 @@ ssovf_close(struct rte_eventdev *dev)
 	return 0;
 }
 
-static int
-ssovf_parsekv(const char *key, const char *value, void *opaque)
-{
-	uint8_t *flag = opaque;
-	uint64_t v;
-	char *end;
-
-	errno = 0;
-	v = strtoul(value, &end, 0);
-	if ((errno != 0) || (value == end) || *end != '\0' || v > 1) {
-		ssovf_log_err("invalid %s value %s", key, value);
-		return -EINVAL;
-	}
-
-	*flag = !!v;
-	return 0;
-}
-
 static int
 ssovf_timvf_caps_get(const struct rte_eventdev *dev, uint64_t flags,
 		     uint32_t *caps, const struct event_timer_adapter_ops **ops)
@@ -879,8 +862,8 @@ ssovf_vdev_probe(struct rte_vdev_device *vdev)
 				"Ignoring unsupported params supplied '%s'",
 				name);
 		} else {
-			ret = rte_kvargs_process(kvlist, TIMVF_ENABLE_STATS_ARG,
-						 ssovf_parsekv,
+			ret = rte_kvargs_process_opt(kvlist, TIMVF_ENABLE_STATS_ARG,
+						     rte_kvargs_handle_bool,
 						 &timvf_enable_stats);
 			if (ret != 0) {
 				ssovf_log_err("%s: Error in timvf stats", name);
-- 
2.53.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFD2606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FMEMk5i1
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D521B42E51;
	Sat,  5 Dec 2026 21:53:32 +0100 (CET)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by mails.dpdk.org (Postfix) with ESMTPS id 182A141141
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:31 +0100 (CET)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so1151274a91.1
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796504009;
 x=1797108809; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tVkoAoUPYYUR9TNLRus5KGh7yUL6YVWbhjiuymuO0V4=;
 b=FMEMk5i1LG3WOPOMvuX90aan04Ul/QiwV0fpr5E3D8WrMTP+yIORAkwDWHxVFnxfFT
 s+cX1K57XrhfahN/1IFiUlZM3B80XntSz/DLWOfCDySxFQOpfSPDskgk+f2tY0Lo4lTM
 8Ub4XDiHFRw58fFDyHhd8vgJpwxERZhj1wPZ4lYghFVeCZbJJvqz52yjmE9WoK4+R2E5
 qRget32Ueizq8CHYR+1QQI0J2RGgnR/AH1a0sUaSCHAxDaQ/4oCUkTtzgO4JsoXYeFO7
 kDvDNFhzBVZ9gRGlRZczmsYDQBqEDXYMCC2yncZNSbSMrn9rJX3WcUfTB/t0qJ3f+WkL
 B1Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504009; x=1797108809;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tVkoAoUPYYUR9TNLRus5KGh7yUL6YVWbhjiuymuO0V4=;
 b=1OrhkFJ7Bc/ATaJDWqrsD8n/nUqa6y2mP/JdpMwDg9WS81hsga/GZXI7mo1kJQIEI8
 8fk6h5VkVhOvtTso0PFGx/NR14mTfx7fqHOaR6UHBfFlwQqPd/X6vvExR2WYOOOCfCjK
 Xg12oOAFdP0UW6oR+qKFh7vWksyxE0lA3nZxlbsVMgfjQiTWh1TzRT3yi8QncM0+lvqW
 uAKCrzKWTbS2XewaShXSQpMipmTJe6jn6zOLVRezVkKRjYqP+ry23/BTY1UlkQgHv0Pp
 JVUE1FHDncCpv7CUP9VNzE+MzGFIGkSp00kfeCFo7ct4Aj6RhNcZAPobVTmyMka1cFBS
 1Cbw==
X-Gm-Message-State: AB4q+uGGqYKhTo57oKBAuOq0OqDa5T19CyLjW8FWR3P/8ASN8OczFNLy
 yFsPHdkPdKPT2C5wkrK3fOCem1M58t7/rOm+KchVRsX1hCXUmLHOn6GglUcvbHuOiUMdnP6Bge0
 BVQd+zGI=
X-Gm-Gg: AZFdTZfibiLUi/bgphWseO3oSad8WjeDrA1QwXPl3EGa1OAaoJZwQTcmH9wF7UrXb0p
 Oq5OpYibmD3vPFYNakkPCkHoLwkroLIe2J39uS5P5yctK725u3i9ynV5e7TEQxyLPjnmm3TbTzj
 sRYbBwr9RrrdFGqO0DjCtSq2j9q17t6WlMHemG8UL2yLpC2rs74sNxPoBW+gFUmW/nStxjBI3ki
 uBiNFF1a9Ha4ILUsL9ApKLjyjrcyq82sTP4bTWwjCAK/APJ2rA9+ydQ7xBibckWNiS1WwaC1/84
 NMq+ZNBFspdxTsBt2cXTw9n+aZ8OV0ySAprLvXqZmBpW8FzkhnSHTxhkypFkDsQJ2/B1iilCkJ3
 nUPD/XjASc1SBtpZaShpEguvZRDZw4Kb+FhgEbo61ZjRDq/A7bMSxVYkl+0UNT/laM51xraC/kz
 7Wb5Qixw4WDpBalc/99IgKeZFdyMABBthA8ixCqbArPtz24rSljLb7KgdjU0XmpJJ0d1YKd5Fiz
 UzLZWyzY5EznwIWTuTRzWpJ1YwUPSplyeRtebvMH0ImsUvx5cEsYDFg2/yxPGtFmFUl11xVWXVI
 6jv7nhuQPRZ2mH250EDaStYpGAEftoQJNxuWoHf2k5OGMTX8cFCXgijAd+EzfsKt5aAG
X-Received: by 2002:a17:90b:4404:b0:3ac:bc3d:6fe8 with SMTP id
 98e67ed59e1d1-3b5e068376amr5680503a91.34.1796504009527; 
 Sat, 05 Dec 2026 12:53:29 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:29 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Liang Ma <liangma@bytedance.com>, Peter Mccarthy <peter.mccarthy@intel.com>
Subject: [PATCH v5 57/68] event/opdl: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:28 -0800
Message-ID: <20261205205221.1131118-58-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205205221.1131118-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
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

All three handlers use atoi(), which cannot report an error, so a
malformed value is silently taken as zero. Zero is within the accepted
range for each of these arguments, so a typo was accepted and quietly
applied rather than rejected.

The booleans use rte_kvargs_process_opt(), so that a bare key with no
value enables the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/event/opdl/opdl_evdev.c | 49 ++++++---------------------------
 1 file changed, 9 insertions(+), 40 deletions(-)

diff --git a/drivers/event/opdl/opdl_evdev.c b/drivers/event/opdl/opdl_evdev.c
index 44a648a11a..37cc603027 100644
--- a/drivers/event/opdl/opdl_evdev.c
+++ b/drivers/event/opdl/opdl_evdev.c
@@ -3,6 +3,7 @@
  */
 
 #include <inttypes.h>
+#include <stdbool.h>
 #include <stdlib.h>
 #include <string.h>
 
@@ -578,38 +579,6 @@ opdl_close(struct rte_eventdev *dev)
 	return 0;
 }
 
-static int
-assign_numa_node(const char *key __rte_unused, const char *value, void *opaque)
-{
-	int *socket_id = opaque;
-	*socket_id = atoi(value);
-	if (*socket_id >= RTE_MAX_NUMA_NODES)
-		return -1;
-	return 0;
-}
-
-static int
-set_do_validation(const char *key __rte_unused, const char *value, void *opaque)
-{
-	int *do_val = opaque;
-	*do_val = atoi(value);
-	if (*do_val != 0)
-		*do_val = 1;
-
-	return 0;
-}
-static int
-set_do_test(const char *key __rte_unused, const char *value, void *opaque)
-{
-	int *do_test = opaque;
-
-	*do_test = atoi(value);
-
-	if (*do_test != 0)
-		*do_test = 1;
-	return 0;
-}
-
 static int
 opdl_probe(struct rte_vdev_device *vdev)
 {
@@ -648,8 +617,8 @@ opdl_probe(struct rte_vdev_device *vdev)
 	struct rte_eventdev *dev;
 	struct opdl_evdev *opdl;
 	int socket_id = rte_socket_id();
-	int do_validation = 0;
-	int do_test = 0;
+	bool do_validation = false;
+	bool do_test = false;
 	int str_len;
 	int test_result = 0;
 
@@ -664,7 +633,7 @@ opdl_probe(struct rte_vdev_device *vdev)
 					name);
 		} else {
 			int ret = rte_kvargs_process(kvlist, NUMA_NODE_ARG,
-					assign_numa_node, &socket_id);
+					rte_kvargs_handle_socket_id, &socket_id);
 			if (ret != 0) {
 				PMD_DRV_LOG(ERR,
 						"%s: Error parsing numa node parameter",
@@ -674,8 +643,8 @@ opdl_probe(struct rte_vdev_device *vdev)
 				return ret;
 			}
 
-			ret = rte_kvargs_process(kvlist, DO_VALIDATION_ARG,
-					set_do_validation, &do_validation);
+			ret = rte_kvargs_process_opt(kvlist, DO_VALIDATION_ARG,
+					rte_kvargs_handle_bool, &do_validation);
 			if (ret != 0) {
 				PMD_DRV_LOG(ERR,
 					"%s: Error parsing do validation parameter",
@@ -684,8 +653,8 @@ opdl_probe(struct rte_vdev_device *vdev)
 				return ret;
 			}
 
-			ret = rte_kvargs_process(kvlist, DO_TEST_ARG,
-					set_do_test, &do_test);
+			ret = rte_kvargs_process_opt(kvlist, DO_TEST_ARG,
+					rte_kvargs_handle_bool, &do_test);
 			if (ret != 0) {
 				PMD_DRV_LOG(ERR,
 					"%s: Error parsing do test parameter",
@@ -732,7 +701,7 @@ opdl_probe(struct rte_vdev_device *vdev)
 	str_len = strlen(name);
 	memcpy(opdl->service_name, name, str_len);
 
-	if (do_test == 1)
+	if (do_test)
 		test_result =  opdl_selftest();
 
 done:
-- 
2.53.0


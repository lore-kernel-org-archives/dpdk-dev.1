Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E84606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e71QGxw6
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 98AB44300B;
	Fri, 11 Dec 2026 19:49:33 +0100 (CET)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by mails.dpdk.org (Postfix) with ESMTPS id D4FB842F83
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:21 +0100 (CET)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8c5ebbc5150so873458b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014960;
 x=1797619760; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tVkoAoUPYYUR9TNLRus5KGh7yUL6YVWbhjiuymuO0V4=;
 b=e71QGxw693/aONYZ1CZnF+XnVNafRF8zzxngHwiaCwVdNB5VfkVAnM6rLTpqJQQKCh
 qsZn7vPV1Y7yJm2QV+HW6EVi2FXfgDPK1YXtVwRmJU2LoGvXHaTZgQxHhwSup6KLmin3
 5YKTDZC6NYKA9cHA1Vd2tBYTxwzuChvLQWqZMfkjmXXE263iwQHfGpJT0o8YE9Ekn/yC
 MyodlJLLHlVFd87YyKN7xIm7a7dfHirxFR/BZNHbw71B3c/wjwx5/NuqrtPn4g3HHWoJ
 bJKJQ6QJyI++pn9YCEf0oIyKF2MkM3gg6Al603BSZBSQP2+wbl9Ux4CXIjHCOCfUVcjS
 BGOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014960; x=1797619760;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tVkoAoUPYYUR9TNLRus5KGh7yUL6YVWbhjiuymuO0V4=;
 b=IFjhamNKa3KuWmmfTSSZLrmsQOVqO98OZD+zyWwgdMHy1XS9CkAWXtGcaGK5OcJ6Xh
 db0OR7ks5UqaoZwCZUbulycjRxpXifOgbhKfTNUYiW+wZI+26WC5Lg+FEvezI0NyEtAj
 Y5hNF+TyY68L+7tyX9+nY9isLkSaBiRNZXlAirzCCHvsMclFLqlFqtGgFn8K5Zmpo4tw
 nik0+UyJwc58cRitUz/2tF0L36HfqQOGGmzVWA76TXLiwYlrLJIQAd0OivDL38Mz4p27
 aiCRfoIjpmjOY0GecEf5OoRel4toNJaTBE89MHXUIZTny7kzqIuQiF+OvwYsN/y73gFl
 H9bw==
X-Gm-Message-State: AB4q+uGgVtsmpjv/fpxhEocJK+LDt7fX06rlrTH11ZipFmh+HVplOQuv
 4/ZTLilz6LavKEMXVmtWkJT2/dN2rgTKD+Yhz4xqGromROKDMclCSeRFv2W8VcEnDW6I3YHVgWO
 E57ns
X-Gm-Gg: AZFdTZfkjyMWfMvIqXEkSpIPqUeiFxOupF2MjnrF4cTxPT+Th14/1yRhI/jwZD2C7H2
 zRnQW/J3Um6luZTUmPKkac04dnH80WpAiAX5V9oUQpv1p5iL3Br1iyAPY/rRlRTYoEA/H19pS70
 329taUtBtAhnLfQ8nPZkpJuQLZSBak8TBmUD7b5z9b11S6HMLIftJdY5KTTHvrWHBDStuHpCmXa
 5DoXCZlYruKPASnsOw49rt8uxKZKifb9r3BroKbcC91Rg9ZblCe/7013IBnDZFIRMv1Drz/iVa/
 2r4eqRkZn2JYg+fnvxXqb5E7lA1B3SkLqGlwUOnj4AGmU5wnvquZfn0As0IlegNd4ImTxTZ2ph8
 sRvujaxjvNkCB2+vp2OIZG9508nbdU3sqxTov/9tH1YRZxf/bKJlZVgzoH2OMaqyzlmr4mCzXGi
 gGYc0KOXnmKaNw+Wi+zqk6dpik9azvyyqxkulLA9MsbjF4HlgW3ZAvDEbvOZ4hYNFOmLQaJrre4
 CBOWAe3W/JGT2O7XHfdLDlUOb/POkLS4xYrplEVg1YJNz/EwfQqrCHXYHpgHyvXXijdvF/LO54F
 wehsMjHHSW8Jdhoq47ZdvWb7maarjhreeoM6+uZv5UH7HDa2QUKy3gGbup/T+6e5OFx1rw==
X-Received: by 2002:a17:90b:3c41:b0:3b5:cf2c:be6 with SMTP id
 98e67ed59e1d1-3b8ba82bfc0mr2541628a91.64.1797014960354; 
 Fri, 11 Dec 2026 10:49:20 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:20 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Liang Ma <liangma@bytedance.com>, Peter Mccarthy <peter.mccarthy@intel.com>
Subject: [PATCH v7 58/69] event/opdl: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:13 -0800
Message-ID: <20261211184829.1063545-59-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211184829.1063545-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261211184829.1063545-1-stephen@networkplumber.org>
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


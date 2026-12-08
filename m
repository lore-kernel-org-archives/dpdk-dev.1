Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF66606A32D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UrunoFTc
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4856742EDB;
	Wed,  9 Dec 2026 00:05:14 +0100 (CET)
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com
 [209.85.214.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 532C442D92
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:12 +0100 (CET)
Received: by mail-pl1-f181.google.com with SMTP id
 d9443c01a7336-2f06ff94acfso2144215ad.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771111;
 x=1797375911; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tVkoAoUPYYUR9TNLRus5KGh7yUL6YVWbhjiuymuO0V4=;
 b=UrunoFTc61CIbOAEWHc4ngPuxHdfz/h/bbInj6ScX9w9ysQL8CBXaoHjI0MkYv4aEL
 PwRqTrOYPMECG1b9uOyUMHSJiuCpQ1QYocM8cJE/h0u1qyq4rQIKMB/ga9JxNynJ17Jm
 tKPZasQRMkWpyFxMbK1Vmwukdbdf+MA2roq+d0B4q1kgOxafeBfHYm5d3ahnhy5r51Aw
 mvxE9GtFpj3ldid1887vh4HOveUDwYVT02ZKp/hSYN1dLERg2X+Lqzy/Rt7A0juWzfaK
 LI1sIQHQL/gy8EHo1xnic0iNbz5IsOLf+NAvDl2J/r2oe/8UX//MdmCRLn7SUWr9/vdV
 VLdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771111; x=1797375911;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tVkoAoUPYYUR9TNLRus5KGh7yUL6YVWbhjiuymuO0V4=;
 b=lTiUiOQ7BfF2TdY+rwmDu2iD8eoPxMHxnhuL2DDgZaheTuND3+VyMDgU8T6BW8Qnmf
 wfoOxEZY3f38CWppPeuWA/PMZYfA34J61gUxFA4Bs3//MdvPCliqLbERDdxPw1GfZ6zx
 TT0ZhtSNO6qMM7rWCmT5ATHxrtPV1GeOMXPLYBZI4IeWof/y50WT4QvLh1kokuIiU8LJ
 Nu8EVmhUIslxahjqc5yppddKF557t6L5ogOWjwJtfDTQbaYk3zT7hj/YF2xHEKpdTLKN
 8Ab5EbCmL2OnGuuGfi2xOWzZI04tJcWcAnbX1py42iM0FuwANW5BOLV1Il6o/RrwYc/j
 fHcg==
X-Gm-Message-State: AB4q+uE0X0uZ9sekYrjx50Ul7ymhD2Ni6ILvb/f0vB+ZLMkOUAInsqcw
 0kwJLuGk+s/iAGE+CvS9KGZGZyJcGfzGdzYwqHQ5bCzjmMmafSC/ank6YYS8R/6sdlQ5UqfmI44
 4qbk2LH0=
X-Gm-Gg: AZFdTZcxcgayFuq7HBdWoy5un/ytufqwL9MQidYZsflaT1BKDLF+yo5SGNWP4DHmILC
 MzQOa9XzILpM02k0IGDwa0QOizBkU5jw1gwU7kCwFFl9XBGGqpN9GzN5Uds5Ad7iEVsfj82Qi6F
 o/VKWBTKqlACdyuGTqcFYwNaFlhsOqs5d3iFTI64FXvWWePiTXWdNg1uGrHQ8t3wlwTHFz4K0QA
 aiJxotXHtMs547pfzjk/nu708Zu8I218oJ5fuZwUOj+Cg9wC8s2e9yciI8uoBMXCb2H7/7JItc0
 puqoZpUYKNZuF5KoyjfxdjPRNynU9IP2dENySiT/y5w+sX3E/S7jPVPSwTe/amPWI59bJRFu/M/
 E80QMfdtMTiTOYSSxU6HQ4K+dDexFkdU2kYIq9FzO9DwG4jDDvrGRdZIxTFSE/3uCf5cLrCARNl
 dd5AFBDVEVrcah0zWjsOkPJ80kZupd6vyod4HjiunZSI417VD/IT8SdirX7dj2Jk1KMJ6FpjSXn
 83yWFmXpOfFpg1E+jiknQl0Iu3ChTNv2c3LIQ1gjddMwbEmzZlrbo938JAdI4tTk6YwIp20KloY
 PuGF57T8rBQgTbHy7mU0bp9bJjbJzX+z+IBE7iAymoTxiNkmcHRaG55OeZNJXJT/CO/mVpIY/gB
 4afS1Q5qv1ROU1Q==
X-Received: by 2002:a17:903:2c5:b0:2ed:ff4a:6d21 with SMTP id
 d9443c01a7336-2f42c56b4c0mr6304595ad.73.1796771110700; 
 Tue, 08 Dec 2026 15:05:10 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.05.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:05:09 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Liang Ma <liangma@bytedance.com>, Peter Mccarthy <peter.mccarthy@intel.com>
Subject: [PATCH v6 57/68] event/opdl: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:41 -0800
Message-ID: <20261208230338.1352062-58-stephen@networkplumber.org>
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


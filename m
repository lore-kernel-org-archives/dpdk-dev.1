Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A15606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rJoUtqMl
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5F65142DCE;
	Sat,  5 Dec 2026 07:26:48 +0100 (CET)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by mails.dpdk.org (Postfix) with ESMTPS id 5B91D42D3F
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:42 +0100 (CET)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so1140336b3a.3
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796452001;
 x=1797056801; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tVkoAoUPYYUR9TNLRus5KGh7yUL6YVWbhjiuymuO0V4=;
 b=rJoUtqMlKQhhygKNTwry34Zmpa527GIxdF3JNi/d81sad95K/JwWIo0ypf2y2qrEGd
 P3mNnJz0iDYWQn1N6qXU3GzGXO9PFdpcqDQEMJMtOf8ZGQvMDS4n+oMJDQ9jO+OvnDqx
 qUBxqdJs5Twn8HqvnGAnRmruUcV8etXMyNQCPkumgqj8ve4sr61suYOLz/ez1+2bzhfW
 rFqzn5fptNTeEPhuNwnaJ9ZD73aLTzI5vaYAV4Y8aJBrGeto1nxi/NAqlOfb223DEQeS
 8fGPhqxGNHpSzOUWCA0+HQcNKsvumI8ibrMg3DLohtK5tZGHtFZstjcylsMCAvv9wReN
 YZyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796452001; x=1797056801;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tVkoAoUPYYUR9TNLRus5KGh7yUL6YVWbhjiuymuO0V4=;
 b=cyoHUVNNxPFpxwBNKTXbKCIqI5xBzDu+0PD0owobfWYlo6CkIqcUpkCRAu1nMOkTAN
 bvtYYwUHFNyFFO+zFIf8GyZaaQq9r6pGfssIKe+ScSLToMm9hZzEoF6hIh+TQuSeDp+5
 97LTaN71JhYfCODTuooqTwCDR4zSltX8eCzgv7/Ow1k4J8WET+AtO8wSnc9FpRIVIWa2
 KDZlkZ4LGWD8F0lAGlaazUqJjodSDMrad7COHtinXKdLpvGma0m2m2TGjXKtHxGMErzp
 auFx9mjOu6oyUJ/PmJRhq3tiCF71cSh9Qsa4vY2CK5BNJ/6HvLiu6JPI9k0eYTVY7MoI
 LOXA==
X-Gm-Message-State: AB4q+uG3NECwQdzqs8qqr+DOjmBPM0Zrp7NtQ/HrAsc625R5JI40vgRH
 l3SmJp2+4Ez8Ddik7RLksQurfpWzF3/pMoRTwjAKWq5gVBkpn1XExMn/jFbFZvnZLO4OvbJyK5g
 MgVLa+80=
X-Gm-Gg: AZFdTZcqqWFxLCmchqAbmYnXJPNZNi78PM4/VjF8QetWfmVTfE6ibY4hu4OhzG/0R2O
 stIS96vJzJ2N/vyD8k/tnpclHM4lpMiUM0mfXPR818xbJGrKFHrwgvWfyjX2S6qOpkZ239lBwcT
 xuG4eKNF4ylITAkcGziADW9pJPouwdYvjMUvXcBO1tai1F41dJc5+1CEcCjcWQ9LNNh4bFg1mml
 bRNXjmQ869Qt+aqZs9abIMAjvnZ5TVqsq/tnexmQS2nKMW0kwov9Ia5+Ot/VT5nKfl5clYcC24r
 zb7xhyKtiA1CB6TGfig8yCRczJNCCZLTjSPbbkmueHz7z0LpPhuePuW3weCgdKP+/R9mbQoztQ5
 gjtrekCkbTkYVBokW1YNHNYMqznFRLk43xeM5kEN7/ECoZTCLSaRdL/Qy8Sdcn9v5EzPfQ76+ey
 3QzDORjdST6b2rkWrn8xpqKITpDLlhCtlRaJnwlfQKM/Op3pEvGSeLZDPkjutDBM4kKE67TN4nK
 Zy94vXZ9cg1QbWQ2EowW0zAJ6Bk9yjWT1x9d0g7Sb01Ubr0EE3vZsY81Ye4TsEAora+VAfRRDm5
 kdpi7GSd1NRyMDCGQ1MHBnh/2cTOfgX+esS7pzEmbFP76WwV4A0z920WS7gHVwtjxYl7
X-Received: by 2002:a17:90b:5844:b0:3ab:2737:3395 with SMTP id
 98e67ed59e1d1-3b5e0694b67mr3740803a91.42.1796452000758; 
 Fri, 04 Dec 2026 22:26:40 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:40 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Liang Ma <liangma@bytedance.com>, Peter Mccarthy <peter.mccarthy@intel.com>
Subject: [PATCH v4 57/68] event/opdl: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:34 -0800
Message-ID: <20261205062551.19553-58-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205062551.19553-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205062551.19553-1-stephen@networkplumber.org>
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


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F37606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MEZ/sxFa
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 69E7F42D66;
	Sat,  5 Dec 2026 07:26:42 +0100 (CET)
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com
 [209.85.216.50])
 by mails.dpdk.org (Postfix) with ESMTPS id C7E044025A
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:35 +0100 (CET)
Received: by mail-pj1-f50.google.com with SMTP id
 98e67ed59e1d1-3b5489c6b26so1105939a91.2
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451994;
 x=1797056794; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U0S0gmJe6KPkUQJ9WANhTQMxveNj6vBs9s3okurROmU=;
 b=MEZ/sxFaLuMh1ZfE6SwliWhIQ/go0EPd6eJEUqrxNoAUjYRpn48N5LSHZ24fLeRKEi
 22OJXQD/GEeKjqfWhfrDrSS49nZ4FjLzpQeBPzF1Cx0YiOGkXIQpbJiC2V5vLY11Bfah
 dh6IQk9j+UDwUAJm54Diw+Qjod7sJb2cTT+CKvSSpJg6qwpI2XoyOKiV7pLsrgSUp29u
 O1/XdHDqBu9Ph8RbKkuB+AgyurT+0iSGv3x3laHN2LCrRrfZpNcs++R9KDNVXFIApcxg
 5r3+VW1lakSZu6t/qKClESkdOlwmUSpf37N9T5jnGhBGyvdcGLVbrpuEJS1PDuOtoNoD
 6MUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451994; x=1797056794;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U0S0gmJe6KPkUQJ9WANhTQMxveNj6vBs9s3okurROmU=;
 b=N6d8KGh7mwtZrToSm9wuN5WFFKutPU60AOTUNWjsEPLtG0XyuDgnc/u/sXvCluS42l
 pehuipywcjnGwrwlA6buLwtMbf0zz0kyqeChh4Gdw2S9b6wHuamNRuOGzd/cBL/YvMsK
 B0xfXIiUnuBJjx9/32PWMfuNMrdmmBXHUi8AcdgMUF7c1rNlAixRhhdo/adwHPp9+ngo
 z41XfNh6kpPIbnq3QXTzyPblWlKMTe/tf45htCB9Lv2+D9vuosfxbAHuTUj1DZFLFznt
 OODK07wZmrfcgvs5YGUJvJBiYHB/uGk5OB7zV50bxvm0u6QZjLXzxftFJsQH0ktZbJuB
 RFew==
X-Gm-Message-State: AB4q+uFsNeLVR1nZUirDgpYKqEC0eNXYvr0xUjoxEF+rvaz4ARgBR+gR
 xIBOaOTmhH40tXxAIEe3N84F1+LKrmaDrm7DwkBwrz28IjgmQ48hgM+heaQnqrjLAvzpywvM/x2
 HlEF7aNI=
X-Gm-Gg: AZFdTZfqTY0d5CAvZdyNl1EteeUtAfeSpwxt4IkfMhCmPIOhoLgS89y5EKfc2z9wU5I
 jqcSDgNbN/mieg4zneQsGIT6wyoepTq76gPwhgAs/gMJ8y8FyphgZD//FX9HfJSMtmMJirGAOXU
 3MCwtVkiX2FXAIGoB4iE9gRHAKjj6HCkz9x+TAl+VoTcryk7eo6yQ8LCtEOqdUmgJZWRySDU1ja
 tS55PLXOPlgA68lSt014PAsrgxIymFpA/enBINIYDlUmGz8SkruIO2mcT+gvbUDyv9YE4UiSym0
 vPiTmkpN8hFa6UODtO6/mDpKQiITg1pmyWRmcUzzGYAY1exlAhaEiPpr79HeD+az0Cmklcwbudk
 uuqJgacy4eER5hRCkIuc8CteMnSyN6mwaYqoCIkoAfk8h+BhYo/yxlMIv5YYEm6Sb9PMoweuZr6
 ZLRqe8/zFW1FhTJ1lfF1+Wt6FEpaUsgybMMw+tdLhpgHc9HZ9A3oGN18wC4GXHAeUCZQYP0uqiz
 ZV+jwaJ8tozrFWqRYr7EU+ZDd/11Rg34uU6Sd2uY/JE9abuiabKIUThqiLicR0QzDmRF/5n5IFu
 M6h+W/Axury2L8XBGZe/LjymtAQhCMlOcka0XfiHclj3ctbfAO7gr48IwYyiJtjiQPie
X-Received: by 2002:a17:90b:2544:b0:3b1:6cab:f68b with SMTP id
 98e67ed59e1d1-3b5e061c4e4mr3934469a91.11.1796451994211; 
 Fri, 04 Dec 2026 22:26:34 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:33 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v4 50/68] event/sw: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:27 -0800
Message-ID: <20261205062551.19553-51-stephen@networkplumber.org>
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

All six handlers use atoi(), which cannot report an error, so a
malformed value is silently taken as zero. Since zero is within the
accepted range for every one of these arguments, a typo such as
"sched_quanta=abc" was accepted and quietly applied as zero.

The lower bound is now part of the conversion, so the separate negative
checks are no longer needed.

refill_once is a boolean, so drop set_refill_once() and use
rte_kvargs_handle_bool(). The registered parameter string said
"=<int>", which was never true, and now says "=<0|1>". A bare
"refill_once" enables it, and the usual spellings are accepted.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/event/sw/sw_evdev.c | 56 ++++++++++++++++---------------------
 1 file changed, 24 insertions(+), 32 deletions(-)

diff --git a/drivers/event/sw/sw_evdev.c b/drivers/event/sw/sw_evdev.c
index adff02bf3e..5e905964ba 100644
--- a/drivers/event/sw/sw_evdev.c
+++ b/drivers/event/sw/sw_evdev.c
@@ -883,23 +883,16 @@ sw_close(struct rte_eventdev *dev)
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
 static int
 set_sched_quanta(const char *key __rte_unused, const char *value, void *opaque)
 {
 	int *quanta = opaque;
-	*quanta = atoi(value);
-	if (*quanta < 0 || *quanta >= 4096)
+	uint64_t val;
+
+	if (rte_kvargs_to_uint(value, 0, 4095, &val) < 0)
 		return -1;
+
+	*quanta = val;
 	return 0;
 }
 
@@ -907,9 +900,12 @@ static int
 set_credit_quanta(const char *key __rte_unused, const char *value, void *opaque)
 {
 	int *credit = opaque;
-	*credit = atoi(value);
-	if (*credit < 0 || *credit >= 128)
+	uint64_t val;
+
+	if (rte_kvargs_to_uint(value, 0, 127, &val) < 0)
 		return -1;
+
+	*credit = val;
 	return 0;
 }
 
@@ -917,9 +913,12 @@ static int
 set_deq_burst_sz(const char *key __rte_unused, const char *value, void *opaque)
 {
 	int *deq_burst_sz = opaque;
-	*deq_burst_sz = atoi(value);
-	if (*deq_burst_sz < 0 || *deq_burst_sz > SCHED_DEQUEUE_MAX_BURST_SIZE)
+	uint64_t val;
+
+	if (rte_kvargs_to_uint(value, 0, SCHED_DEQUEUE_MAX_BURST_SIZE, &val) < 0)
 		return -1;
+
+	*deq_burst_sz = val;
 	return 0;
 }
 
@@ -927,19 +926,12 @@ static int
 set_min_burst_sz(const char *key __rte_unused, const char *value, void *opaque)
 {
 	int *min_burst_sz = opaque;
-	*min_burst_sz = atoi(value);
-	if (*min_burst_sz < 0 || *min_burst_sz > SCHED_DEQUEUE_MAX_BURST_SIZE)
-		return -1;
-	return 0;
-}
+	uint64_t val;
 
-static int
-set_refill_once(const char *key __rte_unused, const char *value, void *opaque)
-{
-	int *refill_once_per_call = opaque;
-	*refill_once_per_call = atoi(value);
-	if (*refill_once_per_call < 0 || *refill_once_per_call > 1)
+	if (rte_kvargs_to_uint(value, 0, SCHED_DEQUEUE_MAX_BURST_SIZE, &val) < 0)
 		return -1;
+
+	*min_burst_sz = val;
 	return 0;
 }
 
@@ -1002,7 +994,7 @@ sw_probe(struct rte_vdev_device *vdev)
 	int credit_quanta = SW_DEFAULT_CREDIT_QUANTA;
 	int min_burst_size = 1;
 	int deq_burst_size = SCHED_DEQUEUE_DEFAULT_BURST_SIZE;
-	int refill_once = 0;
+	bool refill_once = false;
 
 	name = rte_vdev_device_name(vdev);
 	params = rte_vdev_device_args(vdev);
@@ -1015,7 +1007,7 @@ sw_probe(struct rte_vdev_device *vdev)
 				name);
 		} else {
 			int ret = rte_kvargs_process(kvlist, NUMA_NODE_ARG,
-					assign_numa_node, &socket_id);
+					rte_kvargs_handle_socket_id, &socket_id);
 			if (ret != 0) {
 				SW_LOG_ERR(
 					"%s: Error parsing numa node parameter",
@@ -1064,8 +1056,8 @@ sw_probe(struct rte_vdev_device *vdev)
 				return ret;
 			}
 
-			ret = rte_kvargs_process(kvlist, REFIL_ONCE_ARG,
-					set_refill_once, &refill_once);
+			ret = rte_kvargs_process_opt(kvlist, REFIL_ONCE_ARG,
+					rte_kvargs_handle_bool, &refill_once);
 			if (ret != 0) {
 				SW_LOG_ERR(
 					"%s: Error parsing refill once per call switch",
@@ -1157,5 +1149,5 @@ RTE_PMD_REGISTER_VDEV(EVENTDEV_NAME_SW_PMD, evdev_sw_pmd_drv);
 RTE_PMD_REGISTER_PARAM_STRING(event_sw, NUMA_NODE_ARG "=<int> "
 		SCHED_QUANTA_ARG "=<int>" CREDIT_QUANTA_ARG "=<int>"
 		MIN_BURST_SIZE_ARG "=<int>" DEQ_BURST_SIZE_ARG "=<int>"
-		REFIL_ONCE_ARG "=<int>");
+		REFIL_ONCE_ARG "=<0|1>");
 RTE_LOG_REGISTER_DEFAULT(eventdev_sw_log_level, NOTICE);
-- 
2.53.0


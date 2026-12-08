Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F894606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DNn7wnts
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 80E1442D87;
	Wed,  9 Dec 2026 00:05:04 +0100 (CET)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by mails.dpdk.org (Postfix) with ESMTPS id F014842EB2
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:02 +0100 (CET)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f04ad2c46dso2332385ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771101;
 x=1797375901; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U0S0gmJe6KPkUQJ9WANhTQMxveNj6vBs9s3okurROmU=;
 b=DNn7wntsbzdVIqUjGdp3w/AAHkorfYvsEoAlol91YvRIKgxm/W/vIms7xdnKhmV/5Z
 I21Jv+bLdLpZepLs8CXaDtKCiLgRNv6p3xAc2wicjttQV0NgZNIgdQx+/DdXRRby+3DR
 aX2x36ZlpjTZNoHNBhLEbNqzax5Zx/XDijvKU54C7XEOO2TFlBdduVsi0H9r8qHC0n6u
 7hyBSbaFEbHMxIRnwsKejpyTRGT0tGM80Th9cm/dkqQYGQ0xbQoSjFeY+dmAxD5xQs/O
 JQslPwI+7djFVPLZAwWIqkHurDM87aLFvdpJThnqBxM/Pj8cz7Rzn1Y7x3+qC1JncnU0
 wBMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771101; x=1797375901;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U0S0gmJe6KPkUQJ9WANhTQMxveNj6vBs9s3okurROmU=;
 b=M5x2E2F2SMXksipD5iUDqtAsNAY0MS/3uY2Xv/vwaTGEbVIvLawCBRposapkOKgU8j
 2yzZZMJmqZFSye34z7Q8gAsLXI6dVr15k4VIuw98b1DML7elikoOxgCxnVGYz7fYhg8/
 2itO1r/S8snDxF1KcM8UVQf/3HXR1lzHKCnBEodxofeRJ5ETLsyz5UxPCX5jv4mq0KkB
 f7cIGMNN6KTlLyXVDZWr43va3TlpsnhLGQZfNJCgy22ey/kP08KCTl9uDSFUeew2FV+q
 Qh67y0Vp67+qcBwJn/gFjYCNw8O0ZVofwquZaeolXxJmer/O/Q4bWAWAEL4HUkSaEifz
 nYlg==
X-Gm-Message-State: AB4q+uGMmm3HyounlI7h2QH7pknMq227sCQrrubSclHJn3DCIoeufkgr
 mKMFWazoK7K9uMwTr0UlWErLbjd+tcYvbXXj+upUjmA7e381GkcV6xvBBnmIfpJ3lN3kAwnKVSk
 BczOKqXM=
X-Gm-Gg: AZFdTZehBQJmNqGg4hy5w5gDv2O54EhpIP4vANT1mVpFVHOTnQPjy/WMbG+83AHqLd6
 14DEezLLiRxoCWzF9vDzHavQ6KECQ7ifypF+n0Ys2s19TnWtVKNYb7ERGuDuRafGpNlpVZQB/+J
 qD7qZuw17mZSGG8chn1/t7fiMDHI6Qvi96NFw3UYy4ZXg19he5s8d+K4ApSFy88h+6rSkCyyHP1
 PvNcVjkf2bJYl0fdzDiUYleqKJG54VMp1KWXvjCSMmr0imGMmulSact/IJHo5Dpn7DbXqUo7+di
 BvB0CMrF187enYaW1dYw41Qg+CcUmyOzA+22jpIwTo1255oSe6i7Tvxt95HBvVU2uKH+ehNG6l1
 kVHsL3/YMFS0FeJCbevL1flJHEEGB7j1emILfI3QHmolYUYhmRxzzIpDMAn6d0eIX8Yr+np7yI5
 Yf0bMODilMHekWm2+SFpvEhI9hHjoFDeWSLlAkuooHmMjIfGQudCX9DT5ZEIqgkVvwwD+zKhe60
 U42kbY08FbrT1PI0KOocoaxC/ePV3PC4Nh0eEryHBYFancGFLVBawUhVQ6p+wj+73WpJ+m0r3KY
 Cjps9LQoP3OmURLTtRzli15gUHoOkDxafcuZPS0Gh5C1J9g4N9lPR03LjJiy9EzDywCi
X-Received: by 2002:a17:903:41cc:b0:2ed:b7bc:d2a4 with SMTP id
 d9443c01a7336-2f42c5835e4mr8084285ad.62.1796771101483; 
 Tue, 08 Dec 2026 15:05:01 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.05.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:05:00 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v6 50/68] event/sw: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:34 -0800
Message-ID: <20261208230338.1352062-51-stephen@networkplumber.org>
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


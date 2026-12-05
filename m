Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23471606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PWHaukgN
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1428942DE3;
	Sat,  5 Dec 2026 21:53:27 +0100 (CET)
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com
 [209.85.216.44])
 by mails.dpdk.org (Postfix) with ESMTPS id 8B62042DD3
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:24 +0100 (CET)
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3b402824d07so1358219a91.1
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796504003;
 x=1797108803; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U0S0gmJe6KPkUQJ9WANhTQMxveNj6vBs9s3okurROmU=;
 b=PWHaukgNsjl9OoXY0rdZfdN5UfzP/z3RDXEWPthpjkXUXHr94BPR5QT4CuI/gHZ2ya
 BdFn2MCTgmUzYcDsTWp2bCxUY7h/gbIMqsOHtJAGgcnmS5qz0UJ275rUcP1MjbMOSJsL
 4DGd3kj/2ae77objnCc2V1FJaJxe4lY2l581OWRmms+BoxcwMIt/ZLJLEcVeDBXzWDQ/
 ny5gsXsnVSkHs1yvpC65CtH0RYvcNrtAK0/R5HFmwx+1Z/UfW7HgdIm5FhF7jcIB7QSn
 7mT/9qc1qYjLSRoZ+Sc8jYQIrePBqm3BvW690CPDbaMBikKCqsJzQ1IenQlkpwwvb0BY
 3cLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504003; x=1797108803;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U0S0gmJe6KPkUQJ9WANhTQMxveNj6vBs9s3okurROmU=;
 b=AppfODFQXDiPmChCx5feLMatOFaZh2kVNCeTFzJIdENnbPdWa3750udnTYM09dgJW6
 lLx95bWuUar38YuN7m0JD19MUPvRBMfJDhFmbap59Y+lFJhvhKVmIA0r9sur283iBAv0
 Cvelz/3+bWEW2qydvVTC+11C6xZ6zUnhrPIwEK/+PVdDQRM1kzk35SRsmiDadfZdlyY7
 juuIWZXImxhexRN6kcQdLDMs3R4vJrC1qE4JF1LNPaCVdzvNlJin1oU4dJV8WPX0nq//
 UQQRpc1+x8MeFDLl1IZ2EuOnGkgDgkDULHcWM82b9jtdhWB3p7o75LaNjDGr5czlVGHp
 OEZA==
X-Gm-Message-State: AB4q+uFkYpmb9jqJqZhx9L0oXtwauMVnAGK8Hrahw7oYJ6W9Eu+6+VTt
 3Cszrd4rsV6ll91gXHHD2EgRom9hXzVp147aj06yXA1vshRpkv0pjDhePMlGESmIMwOGRjayy3Y
 Z1r7A9hI=
X-Gm-Gg: AZFdTZcZBDFIZcaDUbQWNqZiLX3ZlkfgfVyWWAeoeVrgFq2go1LNUvF7faIZi/jipxi
 AxThtjikQnWbRvMO301mDwqqGVaksMtc/0rliyYUknXfFefCy0ToXH/kVH0+CtUWwx6ANRTitg/
 zcZM0eiJ7dJh7dDqgXiVv5iKAZgZlhHCxgxSiyBbl0zf0RGYMJz/oSuaOBEyry0bl4NhngmmzVk
 FeMOy3esNyE8hTNNs+Sao+x4bMEgZPXpJK356qcf1+9HBiH1Q70i4hmaVTqceE2Qm74bZDF+WTd
 4pqqSUrByKW0vcUS52GIshfqk9/mp2AWpnj2BflaqtbfyPOn+wVPTBWL1nQO5H/r9YQYa95xWeC
 wT3se7MNHTvUOaYN03jgWw0g/agHk06uHeZDuE4jehM0p8WKHjng0nA/ht9jG/iQsettUfrALbM
 vCmH3Eyw8xrAa0eTJosVBTqk4cnfDQ535bG8CVvEgsiZDZRJ3sDKssHlRpg7qKPSQg2QhYEUXgJ
 Ta8JWd8J/Fdra5mfsKhXMwOupYJC/BI2tgSrEqOC0vCnTJGGkDLw1CFDE81XCMnC7c+ckAw25wg
 grgbQN7UsEGLpseBhCzRLnfMu4A6Ja6c3hyludFPY011cj8Far+4wMo6UmVFwLJUEsqelYfR9XV
 3TwRAG8sk6Wwbuw==
X-Received: by 2002:a17:90b:28d0:b0:3ad:aa1a:312e with SMTP id
 98e67ed59e1d1-3b5e05493f2mr5745109a91.3.1796504003026; 
 Sat, 05 Dec 2026 12:53:23 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:22 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v5 50/68] event/sw: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:21 -0800
Message-ID: <20261205205221.1131118-51-stephen@networkplumber.org>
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


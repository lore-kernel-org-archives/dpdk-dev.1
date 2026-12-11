Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF1C606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F9dDlweK
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A1CC442FC7;
	Fri, 11 Dec 2026 19:49:27 +0100 (CET)
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com
 [209.85.215.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 6A59242E51
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:16 +0100 (CET)
Received: by mail-pg1-f172.google.com with SMTP id
 41be03b00d2f7-ce14634f546so440666a12.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014955;
 x=1797619755; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U0S0gmJe6KPkUQJ9WANhTQMxveNj6vBs9s3okurROmU=;
 b=F9dDlweK13GaLGoNSi4kKm6qI/dBTRrmyVAo2ccSPpn9gICHuPFhPGdSlraUDX2GyK
 db/tZxpEuJJQTvDgxUck/zLQrudRFNqUFAx7UGiDaMfCVc1PSbsGgAbAQuLEY8kzNCwS
 467//z4MO4VISGVO8TiTAkeq0uqKBapy5YV1VjMZ4jq+mtBShHPhMVTqbxVbDnGJatz7
 NPPUhOSSL5KXSvfVOkv1yrgPuMWx6lSTkqLwZ/yzN/J5GZGdrzqXiA/8FuiqSeerqS2M
 vkM//7HM1+FT2T2k+IR1VB/9MCtmzM8DP+OEKSBBR7P72lOK8NXjXZnvMwlZviqFqWj8
 PTrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014955; x=1797619755;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U0S0gmJe6KPkUQJ9WANhTQMxveNj6vBs9s3okurROmU=;
 b=pDOArsTQu5VgbkP0g/T7IODRrmCkY5JsJaSOgq7Dl5/ZO9eE9Z+ZpRgqdQwDgmdHhd
 5FiZkQfsxW9/kxcRMJ49+bZ2cSFMSkkl87LgUY1TSFtwvkhE42xR+iWUH1jz34BuM6d3
 8hq6YVu0CJbf/c27RtflYwPbbTiBtt/GlqxT0k/rX+B8QYS79NCbp76UbF7tcOEHXN7B
 nzJ7jwWUEJMfW/LsxsKS0gSU+q6MGOnUpYCF4k8si8/42TXIGenyh9BSudzpGIkZNC8P
 BKvAI6LHCFC8AMhVG1rkASA89oaxzUTg2YqQtiw2zDxQDbqnDMG6lpRBrnDyuPZZSG0V
 PkXA==
X-Gm-Message-State: APuU4Z+knJ8OKfCAhflp++ppu9C0I+T5b4eWq/JVOMJ7R6eckqptIjfJ
 12rfX0M9294THErGowDw3sg1cEVkrGc66L9K0jtkSZedYo87+MHz02rq4L+q56dGAjDtibDlW3k
 fGq/JBA4=
X-Gm-Gg: AZFdTZfusSm4c48ZL2uAlhgski5lXSUHJYFH3NBCHIX/CiazP8brK6Ol8sOCiYDPPNJ
 ASmfp9dtOO9/kWAgJ+uB55MFHjyQcFBQMHCcXBT0qcmbeV6Slu5xXjcnJElodFX5ogR6+glTO9L
 cLq/gaTD9koOdSYIbEau+zz/5kIgWw1R+vn95vgj5bnxm0fxfriDz0mjjn1yvLISsh4fxrrE1Kf
 3oIV1j08V3XEirWHolvs5tRQtZOlNJBjT6R5b1AP7ed6N6ISHIXkZQqbayaGap9c+5pPC+fjNEg
 TqJpXyMywJIWixN0LkCLigY03Euu7Q/WK9NQ3hAKWD4eBZVF0eX/bGUg2FSzDOEjTIJLsAhH+Bf
 R9HHQ0i3j3RjcsD6dn0mpB1ToTelBRq2M07GmAEv0RRlVwl5rqj1iV5aU4nV66m18nT/to2vm3X
 crjJBYeskgAtplrjPSHndbBqaWBctURbcnUCxawbj7A1ailBwz2Woh0SmTQN5QvUZ54e7sBmgO1
 7ZvKsOZLHvrTM2Ziy0RWZczXT+WmzC/01owNUz0zkn1MEKF0+THHVyY2u2Kd1YbhVDNHNL2zm0W
 lUbMUI51PmpWyvHGQoNCwGczpcvK6yPIGSkF2mKPfbTwFDzbJ3pRHYsA0eAfg6QrScnI
X-Received: by 2002:a05:6a20:6a04:b0:3fa:df2d:d3cf with SMTP id
 adf61e73a8af0-41f32788e02mr3811193637.14.1797014954723; 
 Fri, 11 Dec 2026 10:49:14 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:14 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v7 51/69] event/sw: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:06 -0800
Message-ID: <20261211184829.1063545-52-stephen@networkplumber.org>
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


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D20A606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mK+u2Qf+
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0D8CE42E4A;
	Sat,  5 Dec 2026 07:26:56 +0100 (CET)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by mails.dpdk.org (Postfix) with ESMTPS id E2CD442DDA
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:49 +0100 (CET)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso1127891a91.2
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796452008;
 x=1797056808; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dY/H/BLkjalvyjW/vdhvoewLvrvCeqjr7dGbyN5ZMyE=;
 b=mK+u2Qf+X79e5ry/VOaDlgjw4Nit9VZ8AxFRU5go94OYJDw7igqJw4bcmrc0WWI1n7
 iHdqqbTZgqoIQDjXoM4vRRkm4x0/b7oMndNdMpoUh0zllIdkixU10FNpg6sJH9D0fksO
 /wj4sqNdqaJTb3Zm2Lg5F2Rg6iGao4IHLXBA6zBfyymaSjZwpq34RMuw5tLqo4k0p6P/
 jnRLr8beIYZlCTAXt7zFElzirsIbBX8TeRaQyl5Mp5K5UqKBuIH4C6Gf8vJgdchyOX1x
 aEbG02F7mcUb4u9jEVWh9L0l2WsTGcKqJQeXqvM47Um9eBSh0MCqP+T3ZfU7Qkaf3PWB
 w8gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796452008; x=1797056808;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dY/H/BLkjalvyjW/vdhvoewLvrvCeqjr7dGbyN5ZMyE=;
 b=E/UR70/TiVa4gBoEbWBC8i3jzqRrQuamR4UeZVIc49yoclgQI6/73hQMd1y6xM5CX1
 a0rxjjQ4TqRp/2nWtNqQo/ACUKYWoCpFVQqRGNIShhcLvsvQurUGMMizTBZlhabuEQGc
 qi6T8YS6TOTm31/ZXARVUak3RGoVVzQJWDVbzLBi+NgFCPEjllOWOFg1IDRzUi5N2YcZ
 /by+qhua7aQ/GcOQd1q+UbDSoYV/mWaCdH0UC4MmzLj8z/L4sapfpAfJUlPuoYsUMkj0
 ji1Y1/2ZQhHrp393sUv15P47SPvU4dHw+4zj2wi1ZdtsZemSVZJfEoO0RuzFgRzF515O
 cSVA==
X-Gm-Message-State: AB4q+uHNPF4P0Dfo1RgiGY6Ks1dN8ypqJ8abhpa4kNSoHfq10H9uba2m
 cnDRIjZuYrjXK2YbQe3AD2n0ZNusyszcFxEYY0HLYxOlkuCajimwp7lYlfgkE3YBySCEKubq4YN
 8bkYH8J4=
X-Gm-Gg: AZFdTZccPywPwoKUV77qqHcwzwCQ+2oTZdYucdUP3Mk1xD9zSErvJ6QTKQVG/R4vFSB
 Zu5h14wxDfVKlIQpyMT3uNPkeIHl4xCQymwl42BZUNvLDABXjd352+PK4gnCWb82vp02McD8Cti
 I82e9yH9/2mGuRh4Mfe3+jseOTBmFtzfq5lRjoYtz+FaBDG0jGrsv8BugS/dQGdQYeqFn+Lslbd
 97RzbX3me+lB2NgL7UCc4wsPOWN4e7XicIdTep6+I2icDbZWlgFWCH2csciGQXDcxT5U43AxIqW
 lWbJ53AGRdsv6uJt7ZW5PezVWo5i/BqXln7U2Oi7mJ6fxcqq8TdSuzavo0Y0nIGvjsqYAzjfesn
 mfVyf4P0tzW9HSt0AD58xPrYxQnydCxpfYzAPXVZJ8VnUyxvXG/09iBPXgWKFFqNeMIclaLUk0C
 MOEEkYjnwHm943dtQkkhuBj+KCWchgJpKWfu5piUhEL1wm0nhISXSfRbrAWoqwpPGwSm+lMklXW
 g9OystYy2HB2FIJFEVgiCA/EPasQHIWhdz+P/HoD7JeNDzghpYMpdhZiggvzdRel2P2T2VhZrje
 42jcmW7LmOyKwdy6HKBU95f9SoGrRT6YhRl5uc+3yvr3wK9ANsxTyYtKnYcCwzS1w56N
X-Received: by 2002:a17:90b:4c03:b0:3b4:fd89:5f99 with SMTP id
 98e67ed59e1d1-3b5e063ea2bmr4252651a91.17.1796452008326; 
 Fri, 04 Dec 2026 22:26:48 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:48 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v4 67/68] event/sw: use kvargs range handlers
Date: Fri,  4 Dec 2026 22:20:44 -0800
Message-ID: <20261205062551.19553-68-stephen@networkplumber.org>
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

The handlers for sched_quanta, credit_quanta, min_burst and deq_burst
each applied a range and stored the result, and returned -1 without
logging, so a value out of range was rejected with nothing to say what
the range was.

Use rte_kvargs_handle_urange(), which reports it. The per key
SW_LOG_ERR is kept since it names the device, which kvargs cannot.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/event/sw/sw_evdev.c | 89 +++++++++----------------------------
 1 file changed, 21 insertions(+), 68 deletions(-)

diff --git a/drivers/event/sw/sw_evdev.c b/drivers/event/sw/sw_evdev.c
index 5e905964ba..0e83a36f90 100644
--- a/drivers/event/sw/sw_evdev.c
+++ b/drivers/event/sw/sw_evdev.c
@@ -883,58 +883,6 @@ sw_close(struct rte_eventdev *dev)
 	return 0;
 }
 
-static int
-set_sched_quanta(const char *key __rte_unused, const char *value, void *opaque)
-{
-	int *quanta = opaque;
-	uint64_t val;
-
-	if (rte_kvargs_to_uint(value, 0, 4095, &val) < 0)
-		return -1;
-
-	*quanta = val;
-	return 0;
-}
-
-static int
-set_credit_quanta(const char *key __rte_unused, const char *value, void *opaque)
-{
-	int *credit = opaque;
-	uint64_t val;
-
-	if (rte_kvargs_to_uint(value, 0, 127, &val) < 0)
-		return -1;
-
-	*credit = val;
-	return 0;
-}
-
-static int
-set_deq_burst_sz(const char *key __rte_unused, const char *value, void *opaque)
-{
-	int *deq_burst_sz = opaque;
-	uint64_t val;
-
-	if (rte_kvargs_to_uint(value, 0, SCHED_DEQUEUE_MAX_BURST_SIZE, &val) < 0)
-		return -1;
-
-	*deq_burst_sz = val;
-	return 0;
-}
-
-static int
-set_min_burst_sz(const char *key __rte_unused, const char *value, void *opaque)
-{
-	int *min_burst_sz = opaque;
-	uint64_t val;
-
-	if (rte_kvargs_to_uint(value, 0, SCHED_DEQUEUE_MAX_BURST_SIZE, &val) < 0)
-		return -1;
-
-	*min_burst_sz = val;
-	return 0;
-}
-
 static int32_t sw_sched_service_func(void *args)
 {
 	struct rte_eventdev *dev = args;
@@ -990,10 +938,15 @@ sw_probe(struct rte_vdev_device *vdev)
 	struct rte_eventdev *dev;
 	struct sw_evdev *sw;
 	int socket_id = rte_socket_id();
-	int sched_quanta  = SW_DEFAULT_SCHED_QUANTA;
-	int credit_quanta = SW_DEFAULT_CREDIT_QUANTA;
-	int min_burst_size = 1;
-	int deq_burst_size = SCHED_DEQUEUE_DEFAULT_BURST_SIZE;
+	struct rte_kvargs_urange sched_quanta = {
+		.min = 0, .max = 4095, .val = SW_DEFAULT_SCHED_QUANTA };
+	struct rte_kvargs_urange credit_quanta = {
+		.min = 0, .max = 127, .val = SW_DEFAULT_CREDIT_QUANTA };
+	struct rte_kvargs_urange min_burst_size = {
+		.min = 0, .max = SCHED_DEQUEUE_MAX_BURST_SIZE, .val = 1 };
+	struct rte_kvargs_urange deq_burst_size = {
+		.min = 0, .max = SCHED_DEQUEUE_MAX_BURST_SIZE,
+		.val = SCHED_DEQUEUE_DEFAULT_BURST_SIZE };
 	bool refill_once = false;
 
 	name = rte_vdev_device_name(vdev);
@@ -1017,7 +970,7 @@ sw_probe(struct rte_vdev_device *vdev)
 			}
 
 			ret = rte_kvargs_process(kvlist, SCHED_QUANTA_ARG,
-					set_sched_quanta, &sched_quanta);
+					rte_kvargs_handle_urange, &sched_quanta);
 			if (ret != 0) {
 				SW_LOG_ERR(
 					"%s: Error parsing sched quanta parameter",
@@ -1027,7 +980,7 @@ sw_probe(struct rte_vdev_device *vdev)
 			}
 
 			ret = rte_kvargs_process(kvlist, CREDIT_QUANTA_ARG,
-					set_credit_quanta, &credit_quanta);
+					rte_kvargs_handle_urange, &credit_quanta);
 			if (ret != 0) {
 				SW_LOG_ERR(
 					"%s: Error parsing credit quanta parameter",
@@ -1037,7 +990,7 @@ sw_probe(struct rte_vdev_device *vdev)
 			}
 
 			ret = rte_kvargs_process(kvlist, MIN_BURST_SIZE_ARG,
-					set_min_burst_sz, &min_burst_size);
+					rte_kvargs_handle_urange, &min_burst_size);
 			if (ret != 0) {
 				SW_LOG_ERR(
 					"%s: Error parsing minimum burst size parameter",
@@ -1047,7 +1000,7 @@ sw_probe(struct rte_vdev_device *vdev)
 			}
 
 			ret = rte_kvargs_process(kvlist, DEQ_BURST_SIZE_ARG,
-					set_deq_burst_sz, &deq_burst_size);
+					rte_kvargs_handle_urange, &deq_burst_size);
 			if (ret != 0) {
 				SW_LOG_ERR(
 					"%s: Error parsing dequeue burst size parameter",
@@ -1072,10 +1025,10 @@ sw_probe(struct rte_vdev_device *vdev)
 
 	SW_LOG_INFO(
 			"Creating eventdev sw device %s, numa_node=%d, "
-			"sched_quanta=%d, credit_quanta=%d "
-			"min_burst=%d, deq_burst=%d, refill_once=%d",
-			name, socket_id, sched_quanta, credit_quanta,
-			min_burst_size, deq_burst_size, refill_once);
+			"sched_quanta=%"PRIu64", credit_quanta=%"PRIu64" "
+			"min_burst=%"PRIu64", deq_burst=%"PRIu64", refill_once=%d",
+			name, socket_id, sched_quanta.val, credit_quanta.val,
+			min_burst_size.val, deq_burst_size.val, refill_once);
 
 	dev = rte_event_pmd_vdev_init(name,
 			sizeof(struct sw_evdev), socket_id, vdev);
@@ -1096,10 +1049,10 @@ sw_probe(struct rte_vdev_device *vdev)
 	sw->data = dev->data;
 
 	/* copy values passed from vdev command line to instance */
-	sw->credit_update_quanta = credit_quanta;
-	sw->sched_quanta = sched_quanta;
-	sw->sched_min_burst_size = min_burst_size;
-	sw->sched_deq_burst_size = deq_burst_size;
+	sw->credit_update_quanta = credit_quanta.val;
+	sw->sched_quanta = sched_quanta.val;
+	sw->sched_min_burst_size = min_burst_size.val;
+	sw->sched_deq_burst_size = deq_burst_size.val;
 	sw->refill_once_per_iter = refill_once;
 
 	/* register service with EAL */
-- 
2.53.0


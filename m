Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D34D1606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ShXRKzi0
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EC41342EFD;
	Wed,  9 Dec 2026 00:05:27 +0100 (CET)
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com
 [209.85.214.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 4597A42EFF
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:26 +0100 (CET)
Received: by mail-pl1-f181.google.com with SMTP id
 d9443c01a7336-2f0621eec70so3008415ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771125;
 x=1797375925; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dY/H/BLkjalvyjW/vdhvoewLvrvCeqjr7dGbyN5ZMyE=;
 b=ShXRKzi0F2olUwxyikRPePsGm1u82nCON+ksGwSx067pBxD2wIVXJhSj10ye7ooH06
 7g5NAiWU5CZ/yOmEUdcaGovXN4PKqAlEJq1hPFrF20GP5MtJSXabO8V2EwDoyDHclZ3b
 jjanD/sip/tGJquj4QqSGWI6qZXlIPgkZK9Qc1Fhfb0jc6yF4tDDCo48rZMPE9JFky4I
 rLfXFsgDwDkgiICKySGssOrL3jAS2g/DznLo0/EpYOjBfnEYpds323Vei2biRLkDPL0m
 hvciO5+Py/nUYQpERMDmibtm6ZzZsC0kgjUJZBsidyXg2jtbglhwtKc5GWiAKtNy5C3o
 BrqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771125; x=1797375925;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dY/H/BLkjalvyjW/vdhvoewLvrvCeqjr7dGbyN5ZMyE=;
 b=G0i/aWqiWJO86ngenP5jtN44zBHN0iq2/54DXZ5SitSTYVgpciqo/396O/wpVbMwju
 J9vhhFNRmX7YjkVud+6IWvZlbRLEXPFCsUkDLwoM5+6UkIiuCsKjjjMDd6j9gy+vTA8t
 u6vu0/I0mie/VZhUnmutNz8jPVK7ZbFDbvjrZk5fKZFp4F5WHsNrj4akeaucCb9ZxY5f
 zKiwpNlATT+nKuG4yVsWCXIBWB7faPw9EJJaWxqfzZduNH+bpk0HZb1paU0m123goup3
 HCHKpIbxStdlfc7quSOQwAbD9cDikuJssBOmVNglHpUN6lbS0N1edVZ4A/jm+M1eU3aL
 IziQ==
X-Gm-Message-State: AB4q+uFM0lUUdPE6WmxWBTLSNv4jj50gy0/sxc5wepS5VrUPULxvyEVP
 WZ5Fj6jRwel8A3XuryGz0EIe73sUPlPbCqNSGJM8ZZQ0i5JK6fjc1Xl5vdd0+laVivYwq9bAiUC
 VJJ+ulBQ=
X-Gm-Gg: AZFdTZe6BeVw5t5L3n9vjEMZ4IUJsPAQq7WvXS8yg16saUUHKIyMGNRyneSdLiIhiL9
 I8+/395Ctuz/MSRaQfyglWs/PmP1bxP8qGrvxrn+XHfmn1v3uVkc+R+7nKMyv/N+eZVoDwX/nja
 l+eniReKc0rX8a0gouzcGdXlEOucDHojz/8rrMff7BP5HqzIjni/7Y1RIPAPyX6kgbnBd8zyNri
 228DmbzdtW9lyDavrKBX9jJ9Mo5ReP7zLU8eaO1mgkDSE0m+NwWvPLDixWFaLk6kW2BBUBWyA9L
 GrMrfzlRPpu63LW+iLKFQvOP+xIZ3azXoutrYfGUusY6hYi+PzLVdwsC0+zp4MMlCfzQ/xYcbvq
 XMLiPRnQjwizRxawCFqpW1QdHavt/Ca/EKLYwNojgxLbF6nrsVrM7m2aom2dS0pib0cXl/9ZewA
 7MfS/fp+QfRdZB/cdX72ODDy8PAud+KraOtEFxxTxPo8atrHLFW7Cs6SS5fq6w+rBmUPbgjnvkf
 Bgr5yV1gb4TwtHOxh0geM8LZ9IMc7qYtYMskXbq7gFx4HAZ7Ujn+gIGTAOSNDsAomBEaEFjKnY1
 snqtnSzA2pEjOgkn5Q5xJld6Q6BmXY5q4WUDtTQU0RfmYh7peoj2cm0SDaTKdIrlJ8UpSA==
X-Received: by 2002:a17:902:f54d:b0:2f1:a390:dec with SMTP id
 d9443c01a7336-2f42c58da1amr7925565ad.62.1796771124766; 
 Tue, 08 Dec 2026 15:05:24 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.05.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:05:24 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v6 67/68] event/sw: use kvargs range handlers
Date: Tue,  8 Dec 2026 15:02:51 -0800
Message-ID: <20261208230338.1352062-68-stephen@networkplumber.org>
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


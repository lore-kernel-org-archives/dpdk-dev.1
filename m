Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EAA606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GINhgLJ5
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3D32D43291;
	Fri, 11 Dec 2026 19:49:41 +0100 (CET)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 96F8442F69
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:29 +0100 (CET)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8e8253e8cc1so770877b3a.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014968;
 x=1797619768; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dY/H/BLkjalvyjW/vdhvoewLvrvCeqjr7dGbyN5ZMyE=;
 b=GINhgLJ5UZwgNoua2GOGf3mBfFp1wn8IRnS5LTleU66MXVQQ5a7ZtT8bW4+o7oTuzM
 GIMZ059Me+pxyHx3l0hxHdvfEw+zbOSa8GitI3cn/Btp7PQC5FsZh9p3CB8uS0DZMHlS
 oGjY9jFBVy9kQVJZ1HSmyTnnyWrbs1XdZM+MO2JPB0iYJ+Hp7oCz8RvItxKZIT3TS9qC
 dyYXDt/Yh5ZzAEL04lAl2MFCAFf4YgcF8RXx0tqIPH8jdrnyXeaBZG2cbsbuZ43b+KHE
 2BxsSgkErCVXV7ItIwOvhEYWKsXxVbxvmUpBMPcx+t4hQSOFbDdE80j+Fh4wvL19nfxw
 TyzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014968; x=1797619768;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dY/H/BLkjalvyjW/vdhvoewLvrvCeqjr7dGbyN5ZMyE=;
 b=gz+wLUwFCkS8FpsqbzGdAX+e2kZPTj+FAb/SQNO4RAAdzuihiB/LMc8eo2TRCliucB
 ohCPgeuv8pXeGEjtT1oQatZCfM/d7MrTBZKi5hj5opsmpceHEzbFlhaszZsGtBJUsnf1
 dqd0ZrdcaAJUhLsGKWTqZlYg/uIo9DunTrRIDere/BmV221dVhmd6ElKI8/6RIfvXWbX
 0+aNQ78yH6b8E3Hy02c727yBFdi2t0C75o5oR6X04X+rcI+Os4sRwKKW0DKZvs9EgoL5
 wjc65shNlfMVbAZDDOiJScKG/IPmLbXSXXOgc8EdrtpcmVxCn7Ke6RkVrOt8q1iBBKuH
 8veg==
X-Gm-Message-State: AB4q+uHJ/EGPal17DQRB8ZiJKWsFXpGs9vX31DHdDQRxqVof6GZfTY7e
 Jgxvhgm33dnQv3fxLAZYPEGbuOVGR3clCfM7P26DVgLJbxH+MBGMvZ5NDv8JVHPGRth9M27Mrm2
 TYh449O8=
X-Gm-Gg: AZFdTZfy7I2p0mYexyZAyygrbCW600XP9/X3+tbtEEX85Dw5GkELZRGmI+OctUbQKZc
 SnZe+/E/eqxBQVQVUmqbF7i9xwoOgIg0IBySmadbER1XEfxDApepJ4sehT2Oafw8SKTMJzQgCBo
 KFOpJJSJ9GY0SgI+tWW+SG7y8vwgRrQOTbIeQ+NNtocvM6JS7F33b5EQKMdDDWPXPRPpAlPkQ6+
 xcMBP8x57wQrFoNnpjolvvlatOcWojXH0fj7AV0P7scD7QNFjWVBPHGqtV9UpXbbM9Urran9RxT
 yyMkz4bwR854LpqCYgigJaeBm3C3iN5kOPLT0b30GX2x6sLZNRhQB1OiNFOYOPXdjJpmlCG19Z9
 sZdLjxTpzkpVVq+bsT3dWPBor0ul4ej8LHfrdyDsZYjpkMKom/zTKkRVKQVAk/69xNO/4uWWpiW
 dO2G1fv62TVa0Ugj+m+YToMmIbUjxi7DF4CVz46FiVLDpjKaT3L+MqSTL5lGcxDCRIsB7lRHtm4
 rYZGQ9VrCdAeKKoex+SuUOH9DOXmtPSSWMi7qcF6EEq36Rjf9w+Y7kW+ngqprnO8IKomyB8XXU4
 04aia8hVSiRqDXVQRQRkNbkn3JOgSth5QhD9HL0Gn2agiuLBkiLFwRjuvpRVHb21QT/MOw==
X-Received: by 2002:a05:6a00:4b04:b0:89f:7a1b:2bf4 with SMTP id
 d2e1a72fcca58-8e7c41ad46amr3558543b3a.16.1797014968081; 
 Fri, 11 Dec 2026 10:49:28 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:27 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v7 68/69] event/sw: use kvargs range handlers
Date: Fri, 11 Dec 2026 10:46:23 -0800
Message-ID: <20261211184829.1063545-69-stephen@networkplumber.org>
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


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19AFF606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 21:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=R78uoGcZ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AEC3642E84;
	Sat,  5 Dec 2026 21:53:44 +0100 (CET)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by mails.dpdk.org (Postfix) with ESMTPS id CFD1340E78
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:42 +0100 (CET)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8ca6a12efd9so1167184b3a.1
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796504021;
 x=1797108821; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dY/H/BLkjalvyjW/vdhvoewLvrvCeqjr7dGbyN5ZMyE=;
 b=R78uoGcZ3DghvnSe+3uV39SCmaPtuZCNZxhf+QsllkRDtLwTP6FbthFYg7jnpLLfEK
 DPYQrHk9WrV9yTuBE5PdjFVKCpxTVu5SdYbwZ9PV1YzYxHA+Q/oTB70921h8dDsjSS6x
 iOpCz1pH1KX1k9vNhLTjtITzVdW5v1PXktF3FKO+b4ubLa3kt97unEwbPjvchOtqKsAQ
 rf933QAE4sGFV349/BDenJDrq9PaSDN6rWOeCM+DODi9871WCr5m1lZiuKu4v2wD8zRL
 QnYSXWOn3b7+pMuJDrVviZNl7CKd435NlTYzf5/U8Jg/AT/FFCQO7tBfGbW75llV+w6E
 VTuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504021; x=1797108821;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dY/H/BLkjalvyjW/vdhvoewLvrvCeqjr7dGbyN5ZMyE=;
 b=uTciQTPbQ2dunieYJRyKQ3kfbRBGK1L5a6lYC5wKgt9LHoqI6uspxB6hIvfRM0njPw
 NnCqnGoU5bemft2hzCvXQkf2mbfNgUjHP9/rXZRNG1nEv9TJTyq5DVdpkd9ygAhheMFO
 54wEHQ1iHcPJJSn1rzufZdyvvLLa/In3z40TBQURy65gziLH2LTk8UnF+MWFG5pEhOEX
 hO/fr1ddJiPt/YrTU3SPkSJ4vJn0npjVcsTMnfQSgenC7KvDNTxgPxCzzhaMwOYk2gn1
 nQtBHSsyzTexe9xSSRH+IQ+7mfhjrV3ZZim8WHGGR2EKdDphjLFlOaU9Eil6YY/TlDeA
 ZfqA==
X-Gm-Message-State: AB4q+uFeBTDL86AxXqsgR7jwPkr50PS/Xfpseh/oFdn7lZVldmRoLBQe
 u2cBuYF5is1Stq+DlvGMHLmT/f8BFsNd4UFPFkuFvk9Hsc2/ZMKqW7eYQlRzdtS4RMGpSVagw4G
 JmCINwZI=
X-Gm-Gg: AZFdTZdCO+mATM7dairnkyXE1O3jZyycsdrtpw8vrJ78C3NDnc6YaCbgxNuSv/HgBnw
 NyQjd2f3kwiNsgs8v2FqsTK8Ejw4czD/OYbY8ic9dGx6DjCus/qfwZcLkw3uVdUKT+FimkP54f/
 74dO0qG4aMazUORLwGewRyUnD3OjVImQKYBl6qcMl6cojSLK+lvr2wcik9OVOgSGgkxekwtGUqq
 nz7Jh/6nP35ISMV4E3E5a4ZJ0WY9P8UVRHa/n1POuNA+Aiw9eDyf526eOjFfEjSPvSQx/kiSQXz
 xpVX2kx+Y1B6gqosKDElU898+gyPdWHVMMm931KLp9nTSPnb+0tY/vsH4Rv/UoUhapEibjt4sJq
 RDlsbsihL0FdaBrHCiP7zmWUfwLbPSFjHhTr9+2941ZWGn8BAr1p17HH5IS3XFYu9kPehcNppyi
 eXUwodJlMYKUZy115rh607rPWIk6conRKBNYN4Xnw57JEiWBuZMkhneEQjsbxeTSGzooWvS5YB7
 gMSi4Yh3fdAwxBLyEHq2MynM73a8eAvIARvgjsUOYFNrAw/IWKjpC2Pv/nqs/DGcYvn5kI8MFju
 nAlnnDMqxGwvSDiIESmLDMOrfSR7j1wsl1VxqDj14pSod1TEx3p9nbdB/ELOoVufJawaBX7F4Hj
 4XZPE2SShek5NZg==
X-Received: by 2002:a17:90b:4f8f:b0:3ac:aa8d:19eb with SMTP id
 98e67ed59e1d1-3b5e0539962mr4934836a91.3.1796504021277; 
 Sat, 05 Dec 2026 12:53:41 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:40 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v5 67/68] event/sw: use kvargs range handlers
Date: Sat,  5 Dec 2026 12:50:38 -0800
Message-ID: <20261205205221.1131118-68-stephen@networkplumber.org>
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


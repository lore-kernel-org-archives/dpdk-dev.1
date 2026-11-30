Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744FE606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=O67nuFor
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0460C40664;
	Mon, 30 Nov 2026 22:52:16 +0100 (CET)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by mails.dpdk.org (Postfix) with ESMTPS id 78F2C40430
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:10 +0100 (CET)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so5760068b3a.3
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075529;
 x=1796680329; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VjufIWeqOpctLEDFHl9xhDIVmqlxR6yKm+JNVUAsf3o=;
 b=O67nuForPuLDij7KX+KiiWaq4Vz7zZ+bp2bljL9Vsq2V+hT/rS2qspiSZ1s/av4Ab3
 Smgp3QA7D2U556K9p7o1RFAMTsXhBFJ26i+4pLW3srbKWgrbFKGqSR8yApUNky6vsJQW
 JM061qnYMy1g+wT5H/99rb5R/IEhFnNND2GirTtDk/KReqzoRmlayWlqCLjGMO0hv4Hb
 PK6Ok9AMg5uiwn/9CTt809Iku7U/O9y/E5quT6NJ5pMqHn+yawiEYL4zi+ZMjzqOj4Pt
 W4AeDUykSIbq5wf703m61yU4tVNLl0eFyWUAp7P0qvctAXhSwXjTFkjm1/kUNGpScoCR
 TrUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075529; x=1796680329;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VjufIWeqOpctLEDFHl9xhDIVmqlxR6yKm+JNVUAsf3o=;
 b=TsRraPKmxUP/E3k1nfaRg400rXg38n+n7PBxkpVfb2sqV2SsKdZglR3R8mcK64DixX
 Q8ZDaw3u0ODVl+xERVY2PvcHGBZOpWkbzjjZNthVUjq9mIGeBValtKgGNcKT/BDyCrDW
 TYM8tD4Qlf+94KokWM3pdPWwwbAiB1WZTtuWUm4Bjqa/RfuaTJhhd1jn4Ph5+w8IIBif
 vjrJZjcIe5hl6ubqrBubYagniDr9a6/8m5w/EuTUZ/iV0QddjhUxFbWMtGhTeiIS+53I
 ORZVD9ym3RV01LhINy/Vfm4/3y9Gh7Q6wCKFTl/0IWi/UrqI79ycIgHyfJS/KKn4m75o
 cDQA==
X-Gm-Message-State: APuU4Z+lgHubczWbSkEd+4A/EkXziOUJOlUYo5IcFHrdv36P+Ld7YGFT
 06XD5Y+79xYtia7ejMJAhcAHBzf6PN1EIXAR8qT0JaNfx8bsAVBSqCQcQ6ik349M9JVo1eAaKOS
 3oInhqOg=
X-Gm-Gg: AZFdTZdo6Yutonh8hVcDd2+JT+E0qorX5muRUiwXrbL6b/3x1Xp1FYp/UeYQBPkf3xm
 qssmRRVLVD2WZDhMEfWFXbG05qThCwE8UaCUPZ9fcEraEPjFb/XlgybWlUJ4AobosKBLLcxM3MK
 pm4eNcm9CoXukt5NkmW/WZWRkJjnYSANlwmrO3uuXkewd+Zqfs+B+HLBRSq7S5URiRgOVIJVs6b
 kaLGPn3ectN4NQ1qfKnz/87R7BA5mhilgJzII71PyHVbxfnQoeGgilHZg0dOJ5Vbe4oZGeQ9jBy
 0S9agF1m046pltxVA6w13TLqWmJ1QxcFZPgHxmyBcqXluzR458yW15P30Dk6rnNdelir/4wh1xF
 NlwlE/v8dkwmhhILkC8KWWgoq+2wmr+CybAzVTpc+UVjVdTjQ0yjSpTqCsv/oFVMA5AhmbSVkPw
 wHP7ObrtE/QAFQeyLL0Hoty4N8G9NBw0uY4XmPPJ8fqibhVsEVIZv3cmXSJiMI3NQzSeeqcd/ZY
 z4OnhaSpoVrMNSXsGLZgIHch42b5tkKqEnXToR4ISouj0aK3CyjzcxbdCI8C0Yf3ofMA3GteYa3
 7jQmVSsvea+psj7MQGwvTtzr+qGenKxJ/NFnctD1NZCP3ehEkobYY4Xt/ljX7zVZY4+D
X-Received: by 2002:a05:6a00:4b07:b0:878:3538:8f7e with SMTP id
 d2e1a72fcca58-8c87cc42604mr33493474b3a.44.1796075528886; 
 Mon, 30 Nov 2026 13:52:08 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:08 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	stable@dpdk.org
Subject: [PATCH v2 04/38] eventdev: fix vector adapter instance allocation
Date: Mon, 30 Nov 2026 13:49:10 -0800
Message-ID: <20261130215203.886245-5-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130215203.886245-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261130215203.886245-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Creating more than one vector adapter on an event queue always
failed with EEXIST, even though RTE_EVENT_VECTOR_ADAPTER_MAX_
INSTANCE_PER_QUEUE instances are allocated per queue.

The loop searching for a free instance returns NULL as soon as it
finds an instance in use, instead of continuing the search. Only
index zero is ever examined, so the loop increment is never
executed and clang reports it with
-Wunreachable-code-loop-increment.

Remove the early return so the loop scans all instances. The
existing check after the loop reports exhaustion, and now uses
ENOSPC which is the value documented for this case in the API.

Fixes: e12c3754da7a ("eventdev/vector: introduce event vector adapter")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 app/test/test_event_vector_adapter.c    | 19 ++++++++++++++-----
 lib/eventdev/rte_event_vector_adapter.c |  5 +----
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/app/test/test_event_vector_adapter.c b/app/test/test_event_vector_adapter.c
index c6d694421b..da58c478f0 100644
--- a/app/test/test_event_vector_adapter.c
+++ b/app/test/test_event_vector_adapter.c
@@ -5,6 +5,7 @@
 #include <string.h>
 
 #include <rte_common.h>
+#include <rte_errno.h>
 #include <rte_malloc.h>
 
 #include "test.h"
@@ -77,7 +78,7 @@ test_event_vector_adapter_create_multi(void)
 						[RTE_EVENT_VECTOR_ADAPTER_MAX_INSTANCE_PER_QUEUE];
 	struct rte_event_vector_adapter_conf conf;
 	struct rte_event_vector_adapter_info info;
-	int ret, i, j;
+	int ret, i, j, nb;
 
 	memset(&conf, 0, sizeof(conf));
 	memset(&info, 0, sizeof(info));
@@ -100,22 +101,30 @@ test_event_vector_adapter_create_multi(void)
 	conf.ev.event_type = RTE_EVENT_TYPE_VECTOR | RTE_EVENT_TYPE_CPU;
 	conf.ev.sched_type = RTE_SCHED_TYPE_PARALLEL;
 
+	nb = RTE_MIN(info.max_vector_adapters_per_event_queue,
+		     RTE_EVENT_VECTOR_ADAPTER_MAX_INSTANCE_PER_QUEUE);
+
 	for (i = 0; i < evdev_max_queues; i++) {
-		for (j = 0; j < info.max_vector_adapters_per_event_queue; j++) {
-			conf.ev.queue_id = j;
+		for (j = 0; j < nb; j++) {
+			conf.ev.queue_id = i;
 			adapter[i][j] = rte_event_vector_adapter_create(&conf);
 			TEST_ASSERT(adapter[i][j] != NULL, "Failed to create event vector adapter");
 		}
+		/* One more than the per queue limit must fail. */
+		if (nb == RTE_EVENT_VECTOR_ADAPTER_MAX_INSTANCE_PER_QUEUE)
+			TEST_ASSERT(rte_event_vector_adapter_create(&conf) == NULL &&
+					    rte_errno == ENOSPC,
+				    "Created more vector adapters than the queue supports");
 	}
 
 	for (i = 0; i < evdev_max_queues; i++)
-		for (j = 0; j < info.max_vector_adapters_per_event_queue; j++)
+		for (j = 0; j < nb; j++)
 			TEST_ASSERT(adapter[i][j] == rte_event_vector_adapter_lookup(
 							     adapter[i][j]->adapter_id),
 				    "Failed to lookup event vector adapter");
 
 	for (i = 0; i < evdev_max_queues; i++)
-		for (j = 0; j < info.max_vector_adapters_per_event_queue; j++)
+		for (j = 0; j < nb; j++)
 			rte_event_vector_adapter_destroy(adapter[i][j]);
 
 	rte_mempool_free(vector_mp);
diff --git a/lib/eventdev/rte_event_vector_adapter.c b/lib/eventdev/rte_event_vector_adapter.c
index 9a839517c8..a955227c48 100644
--- a/lib/eventdev/rte_event_vector_adapter.c
+++ b/lib/eventdev/rte_event_vector_adapter.c
@@ -193,14 +193,11 @@ rte_event_vector_adapter_create_ext(const struct rte_event_vector_adapter_conf *
 			adapter->used = true;
 			break;
 		}
-		EVVEC_LOG_DBG("adapter %u is already in use", i);
-		rte_errno = EEXIST;
-		return NULL;
 	}
 
 	if (adapter == NULL) {
 		EVVEC_LOG_DBG("no available vector adapters");
-		rte_errno = ENODEV;
+		rte_errno = ENOSPC;
 		return NULL;
 	}
 
-- 
2.53.0


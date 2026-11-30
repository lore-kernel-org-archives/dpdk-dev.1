Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5107C606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ARZ0a3FE
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6FAE540664;
	Mon, 30 Nov 2026 01:28:03 +0100 (CET)
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com
 [209.85.216.41])
 by mails.dpdk.org (Postfix) with ESMTPS id 1FFAF402B2
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:01 +0100 (CET)
Received: by mail-pj1-f41.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so3101597a91.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998479;
 x=1796603279; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VjufIWeqOpctLEDFHl9xhDIVmqlxR6yKm+JNVUAsf3o=;
 b=ARZ0a3FEfqJg2iHqywPOhAtg1P5Y+AEm7pB4DiP44IaBIp+94xj6lNVEhDDd4UA4DD
 t9YbExkzFcROf5/pidHolsOXuDrJNiweLBYSeTEcLltm04Uph1ZYG8DMzoTR1Wa9XnyF
 c2aF/CEISlGj4dmEdcomIzMDfxI1v/988XTPU0wT2q2N+lTWUQ9UFnykxhZNsL0ljlkZ
 0pciSnFMkL56qp4T/+Vr0ROVgWEO+C/EC5g03+lJTkFRQyzwcCvW82JAGN0wHOaoptvD
 gZcSo6PoK9ld8Veu0/Jfob8yNSuFcLzT6z36ZSUi67ahjctRP8JzVYjwb2VO/4LB40S9
 91lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998479; x=1796603279;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VjufIWeqOpctLEDFHl9xhDIVmqlxR6yKm+JNVUAsf3o=;
 b=L8gKG5KM28RwUQ3qVJ7tahIb4PAK8rEPdwtCv/zsi5A8IqhdJnMDBvaw/lCOcbB8vZ
 9NAlPr/M8+94KpBOEHYzCZQFC4vSCcp73YWvowu5fN9aiPe3Z3r2UVI14Qk+f5pBGKtY
 Um+SyUv05tT8y6AXeAoKC/bZZfttA3+sGTbUdS9tesjfaiXRDl9W+/ab0XIwzf34+2LO
 invW1emsE1amRbDaG5F9TUGHGDZqTaKQ35pqMbk3S7giNNo5IYn//oLjcc/LvntBk/Zu
 vFjij7ciJmNXUuRRkibag/AfsKIFtYrs2gmUkl15hSW1P7pwhrW5CzuWnaoQQ+en/oMJ
 FWKg==
X-Gm-Message-State: APuU4Z+mzJ9L9/E5/CMOCfQ9erDhvqHAAr6uXj8uNhAm2FWw86P4CS9+
 I9898DnXVPnYmcHacQgxaO99ouNyj8q3mK5k8yuWoO8mJ+n0t2NXKC/Xl2M0u2kvszN3+oemWmE
 xj+C1LqE=
X-Gm-Gg: AZFdTZdH5GVYR+jerTWOUE5YIaGu+aoCBEo7HCb+SPQIMQbSo6xNAHV0vB5UpREOaII
 33sVqo1B/tiUR4H2OsjgDuv2/YpoIXB++0isBM+THxd7p8DlvsDeUIIC/4NMarUgu2+hrKZP1Wq
 VBXvmFcveMukf7+7KzMTX80cVDtbaZWm0wzxA+vBBv92e/pl7LCnCxC0U+0eSGdf97cRIIFBJEG
 0JkbwJvbinc4BJYEzorp8MXZqhyrhOonLEiiXUkpw/vvC5Rtiov87wS0g0bm1ZoxnD3a+rplCEw
 7da8Xd0XFWYeyeybymt3kLJtp3/yMzQnpS4g3ysOtfxhBmgj56kKa+535pUqXX3NysGQNGkyUeS
 f69+UksBd8JiW0IzgKtKU3Nk02xXr7OOSZkRDxU5Vr8eBVoc0CXoivd9+n+FOkBqVMR8yL1Fbgr
 hPkGCsG9PNcMPBYTfK3vUCrj3SLcMeT99lnuxtErDTZsCuYd13odTYy2uPsiNB4cfFKzReLCJGs
 QYlvlvHMX22PWhCQWPHUQqfTWsgOzBW68PwbBjFYJEC1B1PK8blngxX2M2Mujh4Y+REAA5JQIGG
 Ed6iCdp1oCe0ur2ClNX7Z3FpMVKWn5C1PJDrm92wqk7A9/m83AWSi8SCUGvAAWdhTkOK
X-Received: by 2002:a17:90b:5806:b0:3b5:35eb:5ea4 with SMTP id
 98e67ed59e1d1-3b535eb6000mr10756722a91.55.1795998479479; 
 Sun, 29 Nov 2026 16:27:59 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.27.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:27:59 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Pavan Nikhilesh <pbhagavatula@marvell.com>,
 Jerin Jacob <jerinj@marvell.com>
Subject: [PATCH 03/37] eventdev: fix vector adapter instance allocation
Date: Sun, 29 Nov 2026 16:26:48 -0800
Message-ID: <20261130002752.2342213-4-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130002752.2342213-1-stephen@networkplumber.org>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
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


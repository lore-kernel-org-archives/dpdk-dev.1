Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34040606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EvBsbt8z
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3B38640E49;
	Sat,  5 Dec 2026 07:26:07 +0100 (CET)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by mails.dpdk.org (Postfix) with ESMTPS id A838A40E30
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:03 +0100 (CET)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8a07078200fso988386b3a.2
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451962;
 x=1797056762; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9cFFvtGvFK3iP9b+mCAHftYbiBv8J1DrP5uS0fJETl4=;
 b=EvBsbt8zLQ3+BpCip1DC/LuwJ+ryj0u9KSlyHPZ67Ck34lyUSZUt/on09DFG7k1WE1
 pq6410V8ScaJvYqaXJJX+Ep/7jWPuDrxL/uhcI8KwSNGvk6jPBdHJmWJxIAFKi/8dQ23
 7Wm6DruxiF27mXX5TmxdW7hswzghF8lFNupCaa14YBAPfzhytywy8bN/fsYhUgCWnhHc
 O6q03q7H6qm3woMWqP35Ep3z71xv7RNbgLHGOdSg+4ZL/jrh7++g46pYeeAFpoPvfsyU
 twBYah6+ViOsGIaKzJN7cVEkd3pcqd8V0DkWIL8fMIYBvvR60xbVFdR+cIbswQY6nARk
 6zFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451962; x=1797056762;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9cFFvtGvFK3iP9b+mCAHftYbiBv8J1DrP5uS0fJETl4=;
 b=2Dd5wuxwepJjiLxK663egzJTSxOho6eovzgXMcgyaa3LlJEeEQed1VfCTqXR19gnPy
 +gYhwlXCphEFOAWasKWa55X7SnEluLMkqQHsK1HDJIGKMZaJ0JN3FP3y2mzO9IKoYayx
 hu9a5W2ZqvId6U7hh8LUEy2UuLHY0OQoWUHCdEQYTq+4nmzwQYLIKapIDlhzZA42rvc5
 hnDA3AEcKV+zJqAHJbqqomUqlmVh/zot8/tX7mGbHBuH5yP1f4XQWshlGONQIDONcea0
 wWGDHnIpQZepEFAlrUGd4qPefTta60u8vR5lNlN3mVCgurkr9R9X7Lgkvgpg5pjms3Zk
 Zo7A==
X-Gm-Message-State: AB4q+uHEXNFbv7dsur2NsVakzVhFjkjpNid1TTuK9NcAlWyBDIQ4U0xf
 Zx3aDTQq5mgO5pG6WkxJ05iCGCKD7QdiTPBq7O1QHQFZijqhGDuK/GMMwtFq2HBp1Ar9ZDtHZRR
 HcZR42lk=
X-Gm-Gg: AZFdTZe4HAsa6IwB96CdNX5QxyfzcIFiUYuknoYbCFKW+gkdvvfqMYXDP6BeTUiaFzN
 7wYnyP2J6SuT9URsRdpcdkJGXArS/Euy9oR0Af2dxyNUCtYfcuYUf2BdWrxqtpULmyzeshJyOUM
 jpUv3cYFoYmWEYcM1NqML7EYhSuK49e1Iccj7z684CnDifzBzxE0tc8IPnkTSVtBqfMxX1Ay3UA
 Ir5QdnjP5S4YBC2hLlBWdZME7cWGfBF0d8IXDshvpEedQdI9ge8pdk4M/6vJepcPoBI74uuFzLa
 nNdHSNu6xDdPFqjYgRE57Hcfp+LRPj1fszioWXnbsBhQ0HQo08RNzcQmIPl8ryM8vpXAO2PdOzE
 CEJUlfyyWyBxJNGF1tU6armF2HwLw7QuOaeqY3Z+TU/GdY5Zqs9NKWb0vp5L9K+w5fM/NvWCQPO
 H2fJAXToCdvuJW0a6SMl6xWTi7RDV2k1l/z2SYmbKwDymicNCt220IUutrFoNYmB6j+H6Iec1Ra
 Aoso1MiCv9DiwDfglRRW3oiU4CxHDG6IhTJ4UWp99gb49iS+lz/FG3DVd1g0cLrCd9KH/pjGO7C
 801/BEvmnJXhi9/ALCnk0b7SeLMeUtoneTmkAjTq442juOxbZ/oVLw3nj1F0ChdczBTJ
X-Received: by 2002:a17:90b:2e52:b0:3b5:c654:bd84 with SMTP id
 98e67ed59e1d1-3b5e06bb7c4mr3847798a91.60.1796451962001; 
 Fri, 04 Dec 2026 22:26:02 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:01 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH v4 10/68] kvargs: add a socket ID handler
Date: Fri,  4 Dec 2026 22:19:47 -0800
Message-ID: <20261205062551.19553-11-stephen@networkplumber.org>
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

Device arguments naming a NUMA socket are common, and every driver that
takes one open codes the same range check against RTE_MAX_NUMA_NODES.
They do not agree on what the range is: dlb2 accepts RTE_MAX_NUMA_NODES
itself, and turbo_sw and bbdev_null check only the upper bound, so a
negative socket id is taken as valid.

Add a handler for these: rte_kvargs_handle_socket_id()
It stores through an int and accepts -1,
which is SOCKET_ID_ANY, through RTE_MAX_NUMA_NODES - 1.

SOCKET_ID_ANY is spelled as a literal -1 rather than included from
rte_memory.h, since kvargs sits below EAL.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
Acked-by: Chengwen Feng <fengchengwen@huawei.com>
---
 app/test/test_kvargs.c                 | 31 ++++++++++++++++++++++++++
 doc/guides/prog_guide/devargs.rst      |  5 +++++
 doc/guides/rel_notes/release_27_03.rst |  1 +
 lib/kvargs/rte_kvargs.c                | 18 +++++++++++++++
 lib/kvargs/rte_kvargs.h                | 27 ++++++++++++++++++++++
 5 files changed, 82 insertions(+)

diff --git a/app/test/test_kvargs.c b/app/test/test_kvargs.c
index b74dfd6acb..f05c7918e9 100644
--- a/app/test/test_kvargs.c
+++ b/app/test/test_kvargs.c
@@ -515,6 +515,36 @@ test_handle_bool(void)
 	return TEST_SUCCESS;
 }
 
+static int
+test_handle_socket_id(void)
+{
+	char buf[32];
+
+	/* SOCKET_ID_ANY is a valid socket id, anything below it is not. */
+	CHECK_GOOD(rte_kvargs_handle_socket_id, int, "-1", -1);
+	CHECK_GOOD(rte_kvargs_handle_socket_id, int, "0", 0);
+	CHECK_BAD(rte_kvargs_handle_socket_id, int, "-2");
+	CHECK_BAD(rte_kvargs_handle_socket_id, int, "");
+	CHECK_BAD(rte_kvargs_handle_socket_id, int, "1x");
+
+	/* The last valid value, and the first one past it. */
+	{
+		int socket = 0x5a;
+
+		snprintf(buf, sizeof(buf), "%d", RTE_MAX_NUMA_NODES - 1);
+		TEST_ASSERT_SUCCESS(handle_one(rte_kvargs_handle_socket_id, buf,
+					       &socket), "socket id %s rejected", buf);
+		TEST_ASSERT_EQUAL(socket, RTE_MAX_NUMA_NODES - 1, "wrong socket id");
+
+		snprintf(buf, sizeof(buf), "%d", RTE_MAX_NUMA_NODES);
+		TEST_ASSERT_FAIL(handle_one(rte_kvargs_handle_socket_id, buf,
+					    &socket), "socket id %s accepted", buf);
+		TEST_ASSERT_EQUAL(socket, RTE_MAX_NUMA_NODES - 1, "target clobbered");
+	}
+
+	return TEST_SUCCESS;
+}
+
 static int
 test_kvargs_to_range(void)
 {
@@ -574,6 +604,7 @@ static struct unit_test_suite kvargs_test_suite  = {
 		TEST_CASE(test_handle_unsigned),
 		TEST_CASE(test_handle_signed),
 		TEST_CASE(test_handle_bool),
+		TEST_CASE(test_handle_socket_id),
 		TEST_CASE(test_kvargs_to_range),
 		TEST_CASES_END() /**< NULL terminate unit test array */
 	}
diff --git a/doc/guides/prog_guide/devargs.rst b/doc/guides/prog_guide/devargs.rst
index b73ad20cf6..50ef501b99 100644
--- a/doc/guides/prog_guide/devargs.rst
+++ b/doc/guides/prog_guide/devargs.rst
@@ -255,9 +255,11 @@ conversion handlers provided by kvargs, which do the range checking:
 
    uint16_t queues = 1;
    bool scalar = false;
+   int socket_id = SOCKET_ID_ANY;
 
    rte_kvargs_process(kvlist, "queues", rte_kvargs_handle_u16, &queues);
    rte_kvargs_process_opt(kvlist, "scalar", rte_kvargs_handle_bool, &scalar);
+   rte_kvargs_process(kvlist, "socket_id", rte_kvargs_handle_socket_id, &socket_id);
 
 Boolean arguments accept ``1``, ``y``, ``yes``, ``on`` and ``true``,
 case insensitively, and their negative counterparts. A bare ``scalar``
@@ -266,6 +268,9 @@ rte_kvargs_process_opt(); rte_kvargs_process() rejects a missing value
 first. An empty ``scalar=`` is rejected, since that is what an unset
 shell variable expands to.
 
+An argument naming a NUMA socket uses ``rte_kvargs_handle_socket_id()``,
+which accepts ``SOCKET_ID_ANY`` through ``RTE_MAX_NUMA_NODES - 1``.
+
 For Ethernet devices, use ``rte_eth_devargs_parse()``
 to parse standard Ethernet arguments like representors:
 
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index f98efba364..31b843f089 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -63,6 +63,7 @@ New Features
   See ``rte_kvargs.h`` for the full list.
 
   * Added handlers storing into the integer types and ``bool``.
+  * Added a handler for a NUMA socket id.
 
 
 Removed Items
diff --git a/lib/kvargs/rte_kvargs.c b/lib/kvargs/rte_kvargs.c
index 46241ba944..e8d35bb869 100644
--- a/lib/kvargs/rte_kvargs.c
+++ b/lib/kvargs/rte_kvargs.c
@@ -750,3 +750,21 @@ rte_kvargs_handle_bool(const char *key, const char *value, void *opaque)
 
 	return -EINVAL;
 }
+
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_kvargs_handle_socket_id, 27.03)
+int
+rte_kvargs_handle_socket_id(const char *key, const char *value, void *opaque)
+{
+	int64_t val;
+	int ret;
+
+	/* SOCKET_ID_ANY, which is -1, is a valid socket id. It is spelled
+	 * out here rather than included from EAL, which kvargs sits below.
+	 */
+	ret = kvargs_store_int(key, value, opaque, -1,
+			       RTE_MAX_NUMA_NODES - 1, &val);
+	if (ret == 0)
+		*(int *)opaque = (int)val;
+
+	return ret;
+}
diff --git a/lib/kvargs/rte_kvargs.h b/lib/kvargs/rte_kvargs.h
index 118cf3c79b..acc15607bc 100644
--- a/lib/kvargs/rte_kvargs.h
+++ b/lib/kvargs/rte_kvargs.h
@@ -359,6 +359,33 @@ int rte_kvargs_handle_size(const char *key, const char *value, void *opaque);
 __rte_experimental
 int rte_kvargs_handle_bool(const char *key, const char *value, void *opaque);
 
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Convert a key/value pair to a NUMA socket id.
+ *
+ * Accepts -1, which is SOCKET_ID_ANY, through RTE_MAX_NUMA_NODES - 1.
+ * The bound is the compile time maximum rather than the set of sockets
+ * present on the running system, matching what drivers checked before
+ * this helper existed.
+ *
+ * @param key
+ *   The key, used for error reporting only. May be NULL.
+ * @param value
+ *   The value to convert.
+ * @param opaque
+ *   Pointer to an ``int`` to store the result into. On error it is left
+ *   unmodified.
+ *
+ * @return
+ *   - 0 on success.
+ *   - -EINVAL if the value is malformed, or if @p opaque is NULL.
+ *   - -ERANGE if the value is not a valid socket id.
+ */
+__rte_experimental
+int rte_kvargs_handle_socket_id(const char *key, const char *value, void *opaque);
+
 /**
  * @warning
  * @b EXPERIMENTAL: this API may change without prior notice.
-- 
2.53.0


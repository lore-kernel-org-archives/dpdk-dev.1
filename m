Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99EE606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mnDBZxu/
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B54F542E60;
	Fri, 11 Dec 2026 19:48:49 +0100 (CET)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 8F2AF42DD1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:43 +0100 (CET)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8e1602a5d15so630465b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014922;
 x=1797619722; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ecBTInXa0x13CZ/aDJS6lxMFBM5cC/+n6iEazxICGHs=;
 b=mnDBZxu/wuE+2Jda7QjC50kCpTPqfnQYK/spuF3197k6Yi58sBqJVok9B1UjvMLQF1
 Yb15gTH6CN9kXZ5QlFDabaZpmCA52pTd0V0LATcbVZbe9D8DyMKNBHF7tyA97Jqd6Aii
 r8PpmgcR9V3fjshXHSU+rFJdLw4LPMlsJ8bKurbgTrIIjNZxCybkhs2MiDM5R6BMG88/
 5RMkq4myXZxNtz1x0m1VTWIrkVC1xTENd4ORNBtQXF5dsntXako5XKCtVTuidKjTn8M/
 cJvXImq6B3fUO7ihTPP6DxcVtb8E6A0FnUqeTj8gva+Va32VUc9XZapj751kiyCuUk9Q
 aJUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014922; x=1797619722;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ecBTInXa0x13CZ/aDJS6lxMFBM5cC/+n6iEazxICGHs=;
 b=VtiLBdfvqMgTNBAIXmpFncMOzU+91EJF0PL7MWe8qfzn6Vdv9xmrhGl5FuIZ/FLvMi
 vn7wUMQHQKaFxXZ3NRdMKaVQSLGGW0FwRWKlXt5CDn01nUoX88opMJocxHoxVjai9soN
 GjCYNR1W6lLQBbcfRIy7cMZYJDb7FCNicYFpUPcT+UCEX5WovVQaceccisUUm3SdDLLv
 Q4RZ42Jb8l2Zbm2IobahKeSzqvRSgV5dd/s6OO0OGl92Wp6ZEM8yK9fQVmfTH1oK9DlX
 kI4ucMmNfXlulqlsrp40zntdaE7NzRN9JRaCzhWnHPsG10GKL1wZkvtFZoI5IwBYN2mQ
 ve0w==
X-Gm-Message-State: AB4q+uEDM+ilLhJ94WQYh2dhGNtPPMC2c3ClfvxgCB79oZynWi9oCni7
 okctRlmD5TGOnqZvjk7wPc4VJ6hX06MG/Zr6kBFjwfxduzRfnDYgCcwMN3jqe2eBgEji25pZ6vk
 HfIpnthQ=
X-Gm-Gg: AZFdTZe2MWXaT7QYeiT0VtmyPk8Y2T+jfYZ7cTBozNMz9uA4LUIYB4cEIt6S1QnhI7Y
 fjrZWhvnuzPCSyeDLa/mxMMpL0QUiaLZVosVAqYjoHDSgc4vmLwViGS+CVCX/xdBIGEL5pe4oj2
 NYj5tgrjPywDHHOPNDZRQb88yM+HXQpqy3/NYaWdy3PnVw0qunQxdDErE6KuIGRZr2gMaFu6GU+
 TXM1b5Wy1wtUi/TuwwytM/z1GF42sH/H06gnaPZklPFgLYVaER3jPZ0W9KF5I+697RvYhaDepGz
 q/wmOIod3vtMPXebXsjJ/Tv7WtbNPleNm83IZMenutI1KVuHnRaTmLqcvPt8zjs2gz+SIViA5PI
 L8jIFpo5lTDD2uDjKvKv7NsWq+PZIWJVTgtlMe3At4iuPWwWKJuf9hEt4NIH8FVYnZrg3rZ0Gtc
 w4quMDWzcJU46S383UsP+HK+Qg4AXwEeiRaCu/Mb7BnU2caSWX4XUZZ+zBooMsfxF44ZU/HKp8e
 Zfa5qTtQpqElBHoVplWqyxa4BdKX3mznJkDjtUoprn4KqklYBzOwcVIhwPHJm/jRIzjpPy6fLGm
 wdRbuIwhLb6DZxgQ+aiSaLP71P+qPWsetlquYrbOb+V9+7oruJyt3heGhiXS2eQxxWM3
X-Received: by 2002:a05:6a00:2307:b0:8e3:8df6:2d7d with SMTP id
 d2e1a72fcca58-8e7c72e5829mr3307632b3a.22.1797014922012; 
 Fri, 11 Dec 2026 10:48:42 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:41 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH v7 11/69] kvargs: add a socket ID handler
Date: Fri, 11 Dec 2026 10:45:26 -0800
Message-ID: <20261211184829.1063545-12-stephen@networkplumber.org>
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
index 03c8582ee6..5da49ec70d 100644
--- a/doc/guides/prog_guide/devargs.rst
+++ b/doc/guides/prog_guide/devargs.rst
@@ -255,9 +255,11 @@ conversion handlers provided by kvargs, which do the range checking:
 
    uint16_t queues = 1;
    bool scalar = false;
+   int socket_id = SOCKET_ID_ANY;
 
    rte_kvargs_process(kvlist, "queues", rte_kvargs_handle_u16, &queues);
    rte_kvargs_process_opt(kvlist, "scalar", rte_kvargs_handle_bool, &scalar);
+   rte_kvargs_process(kvlist, "socket_id", rte_kvargs_handle_socket_id, &socket_id);
 
 A numeric value is decimal, or hexadecimal with a ``0x`` or ``0X``
 prefix. A leading zero does not select octal, so ``010`` is ten rather
@@ -273,6 +275,9 @@ rte_kvargs_process_opt(); rte_kvargs_process() rejects a missing value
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
index 0b0595aa59..7b8f99f012 100644
--- a/lib/kvargs/rte_kvargs.c
+++ b/lib/kvargs/rte_kvargs.c
@@ -741,3 +741,21 @@ rte_kvargs_handle_bool(const char *key, const char *value, void *opaque)
 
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


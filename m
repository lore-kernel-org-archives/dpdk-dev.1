Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC739606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=q4mW7vnA
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EC49E427CB;
	Wed,  9 Dec 2026 00:04:08 +0100 (CET)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 135EC427A1
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:07 +0100 (CET)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f1d18fbb98so1277445ad.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771045;
 x=1797375845; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aLXBAxaK7FyW9gPkNO54lkI9O7hsW9vbfokhyWQgZPk=;
 b=q4mW7vnAEOtv2ZlxM5yPFL1dDtyMU8XBkwghfncYszWR6uIRTzYLMdUs+8j+Mwsghq
 30gDGq5MktdmfVV1aYPT7NUBCMt41x5ZW420lTojluKdurVdHQRqOKjHEsBtKLMnoYrW
 ZNh8B+BG+lPmiZaMDVuLMIUavVzf0Owj0qufAktZmSml/0TxcLpJBAkfEsI/arMXfZAd
 SHYa4cKFarGj1jUBu9K7usa6iJYPEUbgdosxTB2wvUi2fFK4YKLz652Mmp5qfeZWpM4e
 QQ+SvzO3LIpQlg6F/hb/4jAoXt/ZNl9K/UCoqmTIBFvLeehbRxT78Jr+M0U6eCjqdjek
 LNiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771045; x=1797375845;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=aLXBAxaK7FyW9gPkNO54lkI9O7hsW9vbfokhyWQgZPk=;
 b=JEwArJGnHTJFn70asXs/cgngJCrT2zb0/DmUXgItwiEux/c7JQYuSuH6nZvw9k7qRx
 BBwiHYk6upDsuZTwueiNl38u81dSDOJeqi1KIH3+V887YVEbV0O396vPkoFRE75GC7jE
 QX+N5Zj+1jPZi/R2RCzy1MjseQuc/D+DhGZqp/BEgC8wiLAJ9YhTuZCofSwTW7/vKaSF
 zX+yx870BaXK6qf/OjWrDNyYy2PsjO3cKMiKsqyWq3yo6WYJkd3DHHDUDAajj2Gmo/ql
 c/GvSdPfRKhIQrj2VP90c8mXCIFtl/HMtqCu1okwAblK2RevzgkzPl0G80ZjHz8tWpCX
 /4TA==
X-Gm-Message-State: AB4q+uFZO9jIx3pzquOWM3/Ihc3gyaGwwHYqjdvv4DTOZZppNSgwUer7
 3FyCuvrXaqI4wbDLW/obz8GIUmT2MzV1tf53BIi4LeMROOMIYZrtwHijlGrmzF/SKzEpMph2DF0
 prmU/MRA=
X-Gm-Gg: AZFdTZeGmkifKn0CabehuIr/qNFMg1US4GKYufO3PQ5Orclgo2Cif0l3kxH7O2TlIRm
 ERNsb1J30cCpeaYy72lov7IfF2T+5EafH5oAceSGMhj/2LgE/rgFmOWCA21bDTRCZnSLYMapMVe
 UCQoBswvBIerCddGbeCxPTXJaazbBwESqu3qf5ok7UIqUbWVda486ss7w8Ra3NXfd7XAV/R7cqa
 DboUzLBexxnTgaVBn4vISb6IoBZWH7P95au/+iCdr74ONIJc6FP2uR5c82YPq41wbvfkyh47ffj
 pR9x1rxylrd8PkfHxX3hiO1b4wNFBGVXIqTRdG1FkDFJBciZxAxJWvJVUWpuCp0EjrB6K2lK8fC
 LzgWQY/aCwtPXWx1Uz6EBzHjogTicWHs35qDJBivWG0rYXu98Oovat2UT9e6S9sXdWqx77u3ql1
 1ygSNxf6W1BT7td+6Gkij3Gh1q6LJ/WSKfPcZsbR6WlcimN2G2rHWCJY7WL1zFSMAvGnkvNClbR
 1d49elI+GR6bpCVG74XJjL/17hvdT1cMNIywkoiTduUccvx919ysN5o6KUqfAvkbUWjqloiCEx9
 REfpw8RYEK0RE1t4e1h41fEZ4WaO4bU0KDnFxoAUD74WjlgdA/EZyPGETVdoghGvirWW
X-Received: by 2002:a17:902:da86:b0:2f0:39c6:8ec8 with SMTP id
 d9443c01a7336-2f42c34fc9amr8917925ad.2.1796771045489; 
 Tue, 08 Dec 2026 15:04:05 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:04 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH v6 10/68] kvargs: add a socket ID handler
Date: Tue,  8 Dec 2026 15:01:54 -0800
Message-ID: <20261208230338.1352062-11-stephen@networkplumber.org>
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


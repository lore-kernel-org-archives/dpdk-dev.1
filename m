Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1950E606A322
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 18:06:56 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 96AB2400D9;
	Mon, 14 Dec 2026 19:06:54 +0100 (CET)
Received: from wh10.alp1.flow.ch (wh10.alp1.flow.ch [185.119.84.194])
 by mails.dpdk.org (Postfix) with ESMTPS id 2B66C400D2
 for <dev@dpdk.org>; Mon, 14 Dec 2026 19:06:53 +0100 (CET)
Received: from [143.58.120.124] (port=60555 helo=localhost)
 by wh10.alp1.flow.ch with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3) (envelope-from <alex@bisonrouter.com>)
 id 1xdARp-000000078Sr-19cW; Mon, 14 Dec 2026 19:06:52 +0100
From: Alex Kiselev <alex@bisonrouter.com>
To: Bruce Richardson <bruce.richardson@intel.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Cc: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2] lpm: add path-compressed IPv6 LPM (lpm6c)
Date: Mon, 14 Dec 2026 19:06:36 +0100
Message-Id: <20261214180636.29025-1-alex@bisonrouter.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - wh10.alp1.flow.ch
X-AntiAbuse: Original Domain - dpdk.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - bisonrouter.com
X-Get-Message-Sender-Via: wh10.alp1.flow.ch: authenticated_id:
 alex@bisonrouter.com
X-Authenticated-Sender: wh10.alp1.flow.ch: alex@bisonrouter.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add lpm6c, an experimental path-compressed DIR24-8 IPv6 LPM
implementation in the lpm library.

By skipping empty intermediate trie levels, lpm6c reduces tbl8 memory
usage and the number of table lookups on sparse deep prefixes. While
primarily motivated by BNG routers with large /64 subscriber FIBs, it
also improves lookup performance across other prefix lengths and
scenarios (/32 through /128), with scalar and 4-way bulk lookup
routines and x86-64 inline assembly paths.

Lookup performance comparison against standard LPM6 and FIB6
(test_lpm6c_perf_cmp, AMD Ryzen 9 5900XT, speedup vs LPM6):

prefix /32 tests
  LPM6c 1.156x, LPM6c ASM 1.452x, LPM6c VEC 1.770x, LPM6c VEC ASM 1.912x
  FIB 0.903x, FIB VEC 1.489x

prefix /48 tests
  LPM6c 1.096x, LPM6c ASM 1.317x, LPM6c VEC 1.206x, LPM6c VEC ASM 1.316x
  FIB 0.980x, FIB VEC 1.101x

prefix /64 tests
  LPM6c 1.755x, LPM6c ASM 2.076x, LPM6c VEC 1.917x, LPM6c VEC ASM 2.145x
  FIB 1.171x, FIB VEC 1.280x

prefix /80 tests
  LPM6c 2.192x, LPM6c ASM 2.634x, LPM6c VEC 2.416x, LPM6c VEC ASM 2.633x
  FIB 1.060x, FIB VEC 1.248x

prefix /128 tests
  LPM6c 4.329x, LPM6c ASM 5.107x, LPM6c VEC 4.713x, LPM6c VEC ASM 5.273x
  FIB 1.216x, FIB VEC 1.349x

Signed-off-by: Alex Kiselev <alex@bisonrouter.com>
---
 MAINTAINERS                            |    5 +
 app/test/meson.build                   |    4 +
 app/test/test_lpm6_data.h              |    1 +
 app/test/test_lpm6c.c                  | 2670 ++++++++++++++++++++++++
 app/test/test_lpm6c_perf.c             |  214 ++
 app/test/test_lpm6c_perf_cmp.c         |  662 ++++++
 app/test/test_lpm6c_stress.c           |  480 +++++
 doc/guides/rel_notes/release_27_03.rst |    8 +
 lib/lpm/meson.build                    |    4 +-
 lib/lpm/rte_lpm6c.c                    | 1381 ++++++++++++
 lib/lpm/rte_lpm6c.h                    | 1694 +++++++++++++++
 11 files changed, 7121 insertions(+), 2 deletions(-)
 create mode 100644 app/test/test_lpm6c.c
 create mode 100644 app/test/test_lpm6c_perf.c
 create mode 100644 app/test/test_lpm6c_perf_cmp.c
 create mode 100644 app/test/test_lpm6c_stress.c
 create mode 100644 lib/lpm/rte_lpm6c.c
 create mode 100644 lib/lpm/rte_lpm6c.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 096232e5d3..03a8a7e405 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1788,6 +1788,11 @@ F: app/test/test_lpm*
 F: app/test/test_func_reentrancy.c
 F: app/test/test_xmmt_ops.h
 
+LPM6C - EXPERIMENTAL
+M: Alex Kiselev <alex@bisonrouter.com>
+F: lib/lpm/rte_lpm6c*
+F: app/test/test_lpm6c*
+
 Membership - EXPERIMENTAL
 M: Yipeng Wang <yipeng1.wang@intel.com>
 M: Sameh Gobriel <sameh.gobriel@intel.com>
diff --git a/app/test/meson.build b/app/test/meson.build
index 2f1cd817cd..4641d02755 100644
--- a/app/test/meson.build
+++ b/app/test/meson.build
@@ -123,7 +123,11 @@ source_file_deps = {
     'test_logs.c': [],
     'test_lpm.c': ['net', 'lpm'],
     'test_lpm6.c': ['lpm'],
+    'test_lpm6c.c': ['lpm'],
     'test_lpm6_perf.c': ['lpm'],
+    'test_lpm6c_perf.c': ['lpm'],
+    'test_lpm6c_perf_cmp.c': ['lpm', 'fib', 'hash'],
+    'test_lpm6c_stress.c': ['lpm'],
     'test_lpm_perf.c': ['net', 'lpm'],
     'test_malloc.c': [],
     'test_malloc_perf.c': [],
diff --git a/app/test/test_lpm6_data.h b/app/test/test_lpm6_data.h
index 2a20b9ec36..c65e0de967 100644
--- a/app/test/test_lpm6_data.h
+++ b/app/test/test_lpm6_data.h
@@ -1058,6 +1058,7 @@ static inline void mask_ip6_prefix(uint8_t *ip_out,
 			mask_out = ~mask_in;
 			ip_out[k] = (ip_in[k] & mask_in)
 					| (ip_out[k] & mask_out);
+			return;
 		} else
 			return;
 
diff --git a/app/test/test_lpm6c.c b/app/test/test_lpm6c.c
new file mode 100644
index 0000000000..ce8ac13e0f
--- /dev/null
+++ b/app/test/test_lpm6c.c
@@ -0,0 +1,2670 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2016-2026 Alex Kiselev, alex at BisonRouter.com
+ */
+
+#include <errno.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <rte_errno.h>
+#include <rte_lpm6c.h>
+#include <rte_memory.h>
+#include <rte_random.h>
+
+#include "test.h"
+#include "test_lpm6_data.h"
+
+#define MAX_DEPTH       128
+#define MAX_RULES       1000000
+#define NUMBER_TBL8S    (1 << 16)
+#define MAX_NUM_TBL8S   (1 << 21)
+
+#define VERIFY_BULK_MAX 256
+#define VERIFY_SINGLE_BULK_N 5
+
+/*
+ * Verify all available lookup variants (single C, single asm, bulk C,
+ * bulk asm) on a vector of n IPv6 addresses.
+ * exp_nh[i] holds the expected next hop on hit, or a negative value on miss.
+ */
+static int
+lpm6c_verify_lookup_bulk(const struct rte_lpm6c *lpm,
+		const struct rte_ipv6_addr *ips,
+		const int32_t *exp_nh, unsigned int n)
+{
+	int32_t res_c[VERIFY_BULK_MAX + 1];
+#ifdef RTE_LPM6C_X86_64_ASM
+	int32_t res_asm[VERIFY_BULK_MAX + 1];
+	uint32_t nh_asm;
+	int st_asm;
+#endif
+	uint32_t nh_c;
+	int st_c;
+	int exp_st;
+	int32_t exp_bulk;
+	unsigned int i;
+
+	if (n > VERIFY_BULK_MAX) {
+		printf("Batch size %u exceeds VERIFY_BULK_MAX %u\n",
+				n, VERIFY_BULK_MAX);
+		return -1;
+	}
+
+	for (i = 0; i < n; i++) {
+		exp_st = exp_nh[i] < 0 ? -ENOENT : 0;
+
+		nh_c = 0;
+		st_c = __rte_lpm6c_lookup(lpm, &ips[i], &nh_c);
+		if (st_c != exp_st ||
+				(exp_st == 0 && nh_c != (uint32_t)exp_nh[i])) {
+			printf("__rte_lpm6c_lookup mismatch at idx %u: "
+					"got (%d, %u), exp (%d, %d)\n",
+					i, st_c, nh_c, exp_st, exp_nh[i]);
+			return -1;
+		}
+
+#ifdef RTE_LPM6C_X86_64_ASM
+		nh_asm = 0;
+		st_asm = __rte_lpm6c_lookup_asm(lpm, &ips[i], &nh_asm);
+		if (st_asm != exp_st ||
+				(exp_st == 0 &&
+				nh_asm != (uint32_t)exp_nh[i])) {
+			printf("__rte_lpm6c_lookup_asm mismatch at idx %u: "
+					"got (%d, %u), exp (%d, %d)\n",
+					i, st_asm, nh_asm, exp_st, exp_nh[i]);
+			return -1;
+		}
+#endif
+	}
+
+	for (i = 0; i <= n; i++)
+		res_c[i] = INT32_MIN;
+
+	st_c = __rte_lpm6c_lookup_bulk(lpm, ips, res_c, n);
+	if (st_c != 0 || res_c[n] != INT32_MIN) {
+		printf("__rte_lpm6c_lookup_bulk failed for n=%u: "
+				"status=%d, sentinel=0x%x\n",
+				n, st_c, (unsigned int)res_c[n]);
+		return -1;
+	}
+
+	for (i = 0; i < n; i++) {
+		exp_bulk = exp_nh[i] < 0 ? -1 : exp_nh[i];
+		if (res_c[i] != exp_bulk) {
+			printf("__rte_lpm6c_lookup_bulk mismatch at idx %u/%u: "
+					"got %d, exp %d\n",
+					i, n, res_c[i], exp_bulk);
+			return -1;
+		}
+	}
+
+#ifdef RTE_LPM6C_X86_64_ASM
+	for (i = 0; i <= n; i++)
+		res_asm[i] = INT32_MIN;
+
+	st_asm = __rte_lpm6c_lookup_bulk_asm(lpm, ips, res_asm, n);
+	if (st_asm != 0 || res_asm[n] != INT32_MIN) {
+		printf("__rte_lpm6c_lookup_bulk_asm failed for n=%u: "
+				"status=%d, sentinel=0x%x\n",
+				n, st_asm, (unsigned int)res_asm[n]);
+		return -1;
+	}
+
+	for (i = 0; i < n; i++) {
+		exp_bulk = exp_nh[i] < 0 ? -1 : exp_nh[i];
+		if (res_asm[i] != exp_bulk) {
+			printf("__rte_lpm6c_lookup_bulk_asm mismatch at "
+					"idx %u/%u: got %d, exp %d\n",
+					i, n, res_asm[i], exp_bulk);
+			return -1;
+		}
+	}
+#endif
+
+	return 0;
+}
+
+/*
+ * Verify all available lookup variants (single C, single asm, bulk C,
+ * bulk asm) for a single IPv6 address. Bulk variants are called with
+ * VERIFY_SINGLE_BULK_N (5) elements to exercise both the 4-way loop and
+ * the scalar tail.
+ */
+static int
+lpm6c_verify_lookup(const struct rte_lpm6c *lpm,
+		const struct rte_ipv6_addr *ip,
+		int exp_status, uint32_t exp_nh)
+{
+	struct rte_ipv6_addr ips[VERIFY_SINGLE_BULK_N];
+	int32_t res_c[VERIFY_SINGLE_BULK_N + 1];
+#ifdef RTE_LPM6C_X86_64_ASM
+	int32_t res_asm[VERIFY_SINGLE_BULK_N + 1];
+	uint32_t nh_asm;
+	int st_asm;
+#endif
+	uint32_t nh_c;
+	int32_t exp_bulk;
+	int st_c;
+	unsigned int i;
+
+	nh_c = 0;
+	st_c = __rte_lpm6c_lookup(lpm, ip, &nh_c);
+	if (st_c != exp_status || (exp_status == 0 && nh_c != exp_nh)) {
+		printf("__rte_lpm6c_lookup mismatch: got (%d, %u), "
+				"exp (%d, %u)\n",
+				st_c, nh_c, exp_status, exp_nh);
+		return -1;
+	}
+
+#ifdef RTE_LPM6C_X86_64_ASM
+	nh_asm = 0;
+	st_asm = __rte_lpm6c_lookup_asm(lpm, ip, &nh_asm);
+	if (st_asm != exp_status || (exp_status == 0 && nh_asm != exp_nh)) {
+		printf("__rte_lpm6c_lookup_asm mismatch: got (%d, %u), "
+				"exp (%d, %u)\n",
+				st_asm, nh_asm, exp_status, exp_nh);
+		return -1;
+	}
+#endif
+
+	exp_bulk = exp_status == 0 ? (int32_t)exp_nh : -1;
+	for (i = 0; i < VERIFY_SINGLE_BULK_N; i++) {
+		ips[i] = *ip;
+		res_c[i] = INT32_MIN;
+	}
+	res_c[VERIFY_SINGLE_BULK_N] = INT32_MIN;
+
+	st_c = __rte_lpm6c_lookup_bulk(lpm, ips, res_c, VERIFY_SINGLE_BULK_N);
+	if (st_c != 0 || res_c[VERIFY_SINGLE_BULK_N] != INT32_MIN) {
+		printf("__rte_lpm6c_lookup_bulk failed: status=%d, "
+				"sentinel=0x%x\n", st_c,
+				(unsigned int)res_c[VERIFY_SINGLE_BULK_N]);
+		return -1;
+	}
+	for (i = 0; i < VERIFY_SINGLE_BULK_N; i++) {
+		if (res_c[i] != exp_bulk) {
+			printf("__rte_lpm6c_lookup_bulk mismatch at lane %u: "
+					"got %d, exp %d\n",
+					i, res_c[i], exp_bulk);
+			return -1;
+		}
+	}
+
+#ifdef RTE_LPM6C_X86_64_ASM
+	for (i = 0; i <= VERIFY_SINGLE_BULK_N; i++)
+		res_asm[i] = INT32_MIN;
+
+	st_asm = __rte_lpm6c_lookup_bulk_asm(lpm, ips, res_asm,
+			VERIFY_SINGLE_BULK_N);
+	if (st_asm != 0 || res_asm[VERIFY_SINGLE_BULK_N] != INT32_MIN) {
+		printf("__rte_lpm6c_lookup_bulk_asm failed: status=%d, "
+				"sentinel=0x%x\n", st_asm,
+				(unsigned int)res_asm[VERIFY_SINGLE_BULK_N]);
+		return -1;
+	}
+	for (i = 0; i < VERIFY_SINGLE_BULK_N; i++) {
+		if (res_asm[i] != exp_bulk) {
+			printf("__rte_lpm6c_lookup_bulk_asm mismatch at "
+					"lane %u: got %d, exp %d\n",
+					i, res_asm[i], exp_bulk);
+			return -1;
+		}
+	}
+#endif
+
+	return 0;
+}
+
+/*
+ * Check that rte_lpm6c_create fails gracefully for incorrect user input
+ * arguments
+ */
+static int
+test00_create_invalid(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	/* rte_lpm6c_create: lpm name == NULL */
+	lpm = rte_lpm6c_create(NULL, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm == NULL, "Assertion failed: lpm == NULL");
+
+	/* rte_lpm6c_create: max_rules = 0 */
+	/* Note: __func__ inserts the function name, in this case "test00_create_invalid". */
+	config.max_rules = 0;
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm == NULL, "Assertion failed: lpm == NULL");
+
+	/* socket_id < -1 is invalid */
+	config.max_rules = MAX_RULES;
+	lpm = rte_lpm6c_create(__func__, -2, &config);
+	TEST_ASSERT(lpm == NULL, "Assertion failed: lpm == NULL");
+
+	/* rte_lpm6c_create: number_tbl8s = 0 */
+	config.number_tbl8s = 0;
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm == NULL && rte_errno == EINVAL,
+			"Assertion failed: lpm == NULL && rte_errno == EINVAL");
+
+	/* rte_lpm6c_create: number_tbl8s is bigger than the maximum */
+	config.number_tbl8s = MAX_NUM_TBL8S + 1;
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm == NULL && rte_errno == EINVAL,
+			"Assertion failed: lpm == NULL && rte_errno == EINVAL");
+
+	/* rte_lpm6c_create: max_rules exceeds hash table entry limit */
+	config.number_tbl8s = NUMBER_TBL8S;
+	config.max_rules = UINT32_MAX;
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm == NULL && rte_errno == EINVAL,
+			"Assertion failed: lpm == NULL && rte_errno == EINVAL");
+
+	/* rte_lpm6c_create: name length >= RTE_LPM6C_NAMESIZE */
+	config.max_rules = MAX_RULES;
+	lpm = rte_lpm6c_create("01234567890123456789012345678901",
+			SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm == NULL && rte_errno == EINVAL,
+			"Assertion failed: lpm == NULL && rte_errno == EINVAL");
+
+	/* rte_lpm6c_create: config = NULL */
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, NULL);
+	TEST_ASSERT(lpm == NULL && rte_errno == EINVAL,
+			"Assertion failed: lpm == NULL && rte_errno == EINVAL");
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Creates two different LPM tables. Tries to create a third one with the same
+ * name as the first one and expects the create function to return the same
+ * pointer.
+ */
+static int
+test01_create_multi(void)
+{
+	struct rte_lpm6c *lpm1 = NULL, *lpm2 = NULL, *lpm3 = NULL;
+	struct rte_lpm6c_config config;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	/* rte_lpm6c_create: lpm name == LPM1 */
+	lpm1 = rte_lpm6c_create("LPM1", SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm1 != NULL, "Assertion failed: lpm1 != NULL");
+
+	/* rte_lpm6c_create: lpm name == LPM2 */
+	lpm2 = rte_lpm6c_create("LPM2", SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm2 != NULL, "Assertion failed: lpm2 != NULL");
+
+	/* rte_lpm6c_create: duplicate name fails with EEXIST */
+	lpm3 = rte_lpm6c_create("LPM1", SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm3 == NULL && rte_errno == EEXIST,
+			"Assertion failed: lpm3 == NULL && rte_errno == EEXIST");
+
+	rte_lpm6c_free(lpm1);
+	rte_lpm6c_free(lpm2);
+
+	/* Two distinct 31-character names (max length) must not collide. */
+	lpm1 = rte_lpm6c_create("long_lpm6c_name_prefix_0123456a",
+			SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm1 != NULL, "Assertion failed: lpm1 != NULL");
+
+	lpm2 = rte_lpm6c_create("long_lpm6c_name_prefix_0123456b",
+			SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm2 != NULL, "Assertion failed: lpm2 != NULL");
+	TEST_ASSERT(rte_lpm6c_find_existing(
+			"long_lpm6c_name_prefix_0123456a") == lpm1,
+			"rte_lpm6c_find_existing failed for first 31-char name");
+	TEST_ASSERT(rte_lpm6c_find_existing(
+			"long_lpm6c_name_prefix_0123456b") == lpm2,
+			"rte_lpm6c_find_existing failed for second 31-char name");
+
+	rte_lpm6c_free(lpm1);
+	rte_lpm6c_free(lpm2);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Create lpm table then delete lpm table 20 times
+ * Use a slightly different rules size each time
+ */
+static int
+test02_free_multi(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	int32_t i;
+
+	config = (struct rte_lpm6c_config){
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	/* rte_lpm6c_free: Free NULL */
+	for (i = 0; i < 20; i++) {
+		config.max_rules = MAX_RULES - i;
+		lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+		TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+		rte_lpm6c_free(lpm);
+	}
+
+	/* Can not test free so return success */
+	return TEST_SUCCESS;
+}
+
+/*
+ * Call rte_lpm6c_free for NULL pointer user input. Note: free has no return and
+ * therefore it is impossible to check for failure but this test is added to
+ * increase function coverage metrics and to validate that freeing null does
+ * not crash.
+ */
+static int
+test03_free_null(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	rte_lpm6c_free(lpm);
+	rte_lpm6c_free(NULL);
+	return TEST_SUCCESS;
+}
+
+/*
+ * Check that rte_lpm6c_add fails gracefully for incorrect user input arguments
+ */
+static int
+test04_add_invalid(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+
+	struct rte_ipv6_addr ip = RTE_IPV6_ADDR_UNSPEC;
+	uint8_t depth = 24, next_hop = 100;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	/* rte_lpm6c_add: lpm == NULL */
+	status = rte_lpm6c_add(NULL, &ip, depth, next_hop);
+	TEST_ASSERT(status < 0, "Assertion failed: status < 0");
+
+	/*Create valid lpm to use in rest of test. */
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	/* rte_lpm6c_add: depth < 1 */
+	status = rte_lpm6c_add(lpm, &ip, 0, next_hop);
+	TEST_ASSERT(status < 0, "Assertion failed: status < 0");
+
+	/* rte_lpm6c_add: depth > MAX_DEPTH */
+	status = rte_lpm6c_add(lpm, &ip, (MAX_DEPTH + 1), next_hop);
+	TEST_ASSERT(status < 0, "Assertion failed: status < 0");
+
+	/* rte_lpm6c_add: next_hop > RTE_LPM6C_TBL8_BITMASK */
+	status = rte_lpm6c_add(lpm, &ip, depth, RTE_LPM6C_TBL8_BITMASK + 1);
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+
+	status = rte_lpm6c_add(lpm, &ip, depth, UINT32_MAX);
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Check that rte_lpm6c_delete fails gracefully for incorrect user input
+ * arguments
+ */
+static int
+test05_delete_invalid(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip = RTE_IPV6_ADDR_UNSPEC;
+	uint8_t depth = 24;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	/* rte_lpm_delete: lpm == NULL */
+	status = rte_lpm6c_delete(NULL, &ip, depth);
+	TEST_ASSERT(status < 0, "Assertion failed: status < 0");
+
+	/*Create valid lpm to use in rest of test. */
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	/* rte_lpm_delete: depth < 1 */
+	status = rte_lpm6c_delete(lpm, &ip, 0);
+	TEST_ASSERT(status < 0, "Assertion failed: status < 0");
+
+	/* rte_lpm_delete: depth > MAX_DEPTH */
+	status = rte_lpm6c_delete(lpm, &ip, (MAX_DEPTH + 1));
+	TEST_ASSERT(status < 0, "Assertion failed: status < 0");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Check that single-address lookup entry points fail gracefully
+ * for incorrect user input arguments.
+ */
+static int
+test06_lookup_invalid(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip = RTE_IPV6_ADDR_UNSPEC;
+	uint32_t next_hop_return = 0;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	/* rte_lpm6c_lookup: lpm == NULL */
+	status = rte_lpm6c_lookup(NULL, &ip, &next_hop_return);
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+
+	/* __rte_lpm6c_lookup: lpm == NULL */
+	status = __rte_lpm6c_lookup(NULL, &ip, &next_hop_return);
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+
+#ifdef RTE_LPM6C_X86_64_ASM
+	/* __rte_lpm6c_lookup_asm: lpm == NULL */
+	status = __rte_lpm6c_lookup_asm(NULL, &ip, &next_hop_return);
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+#endif
+
+	/* Create valid lpm to use in rest of test. */
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	/* rte_lpm6c_lookup: ip = NULL */
+	status = rte_lpm6c_lookup(lpm, NULL, &next_hop_return);
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+
+	/* rte_lpm6c_lookup: next_hop = NULL */
+	status = rte_lpm6c_lookup(lpm, &ip, NULL);
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+
+	/* __rte_lpm6c_lookup: ip = NULL */
+	status = __rte_lpm6c_lookup(lpm, NULL, &next_hop_return);
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+
+	/* __rte_lpm6c_lookup: next_hop = NULL */
+	status = __rte_lpm6c_lookup(lpm, &ip, NULL);
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+
+#ifdef RTE_LPM6C_X86_64_ASM
+	/* __rte_lpm6c_lookup_asm: ip = NULL */
+	status = __rte_lpm6c_lookup_asm(lpm, NULL, &next_hop_return);
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+
+	/* __rte_lpm6c_lookup_asm: next_hop = NULL */
+	status = __rte_lpm6c_lookup_asm(lpm, &ip, NULL);
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+#endif
+
+	/* Valid arguments on an empty table must return a lookup miss. */
+	status = __rte_lpm6c_lookup(lpm, &ip, &next_hop_return);
+	TEST_ASSERT(status == -ENOENT, "Assertion failed: status == -ENOENT");
+#ifdef RTE_LPM6C_X86_64_ASM
+	status = __rte_lpm6c_lookup_asm(lpm, &ip, &next_hop_return);
+	TEST_ASSERT(status == -ENOENT, "Assertion failed: status == -ENOENT");
+#endif
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Check that bulk lookup entry points fail gracefully
+ * for incorrect user input arguments.
+ */
+static int
+test07_lookup_bulk_invalid(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ips[10];
+	int32_t next_hop_return[10];
+	unsigned int i;
+	int32_t status = 0;
+
+	memset(ips, 0, sizeof(ips));
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	/* rte_lpm6c_lookup_bulk: lpm == NULL */
+	status = rte_lpm6c_lookup_bulk(NULL, ips, next_hop_return, RTE_DIM(ips));
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+
+	/* __rte_lpm6c_lookup_bulk: lpm == NULL */
+	status = __rte_lpm6c_lookup_bulk(NULL, ips, next_hop_return,
+			RTE_DIM(ips));
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+
+#ifdef RTE_LPM6C_X86_64_ASM
+	/* __rte_lpm6c_lookup_bulk_asm: lpm == NULL */
+	status = __rte_lpm6c_lookup_bulk_asm(NULL, ips, next_hop_return,
+			RTE_DIM(ips));
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+#endif
+
+	/* Create valid lpm to use in rest of test. */
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	/* rte_lpm6c_lookup_bulk: ip = NULL */
+	status = rte_lpm6c_lookup_bulk(lpm, NULL, next_hop_return, RTE_DIM(ips));
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+
+	/* rte_lpm6c_lookup_bulk: next_hop = NULL */
+	status = rte_lpm6c_lookup_bulk(lpm, ips, NULL, RTE_DIM(ips));
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+
+	/* __rte_lpm6c_lookup_bulk: ip = NULL */
+	status = __rte_lpm6c_lookup_bulk(lpm, NULL, next_hop_return,
+			RTE_DIM(ips));
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+
+	/* __rte_lpm6c_lookup_bulk: next_hop = NULL */
+	status = __rte_lpm6c_lookup_bulk(lpm, ips, NULL, RTE_DIM(ips));
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+
+#ifdef RTE_LPM6C_X86_64_ASM
+	/* __rte_lpm6c_lookup_bulk_asm: ip = NULL */
+	status = __rte_lpm6c_lookup_bulk_asm(lpm, NULL, next_hop_return,
+			RTE_DIM(ips));
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+
+	/* __rte_lpm6c_lookup_bulk_asm: next_hop = NULL */
+	status = __rte_lpm6c_lookup_bulk_asm(lpm, ips, NULL, RTE_DIM(ips));
+	TEST_ASSERT(status == -EINVAL, "Assertion failed: status == -EINVAL");
+#endif
+
+	/* Valid arguments on an empty table must return misses, and n=0 is a no-op. */
+	next_hop_return[0] = INT32_MIN;
+	status = __rte_lpm6c_lookup_bulk(lpm, ips, next_hop_return, 0);
+	TEST_ASSERT(status == 0 && next_hop_return[0] == INT32_MIN,
+			"Assertion failed: status == 0 && next_hop_return[0] == INT32_MIN");
+#ifdef RTE_LPM6C_X86_64_ASM
+	next_hop_return[0] = INT32_MIN;
+	status = __rte_lpm6c_lookup_bulk_asm(lpm, ips, next_hop_return, 0);
+	TEST_ASSERT(status == 0 && next_hop_return[0] == INT32_MIN,
+			"Assertion failed: status == 0 && next_hop_return[0] == INT32_MIN");
+#endif
+	memset(next_hop_return, 0, sizeof(next_hop_return));
+	status = __rte_lpm6c_lookup_bulk(lpm, ips, next_hop_return,
+			RTE_DIM(ips));
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	for (i = 0; i < RTE_DIM(ips); i++)
+		TEST_ASSERT(next_hop_return[i] == -1, "Assertion failed: next_hop_return[i] == -1");
+#ifdef RTE_LPM6C_X86_64_ASM
+	memset(next_hop_return, 0, sizeof(next_hop_return));
+	status = __rte_lpm6c_lookup_bulk_asm(lpm, ips, next_hop_return,
+			RTE_DIM(ips));
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	for (i = 0; i < RTE_DIM(ips); i++)
+		TEST_ASSERT(next_hop_return[i] == -1, "Assertion failed: next_hop_return[i] == -1");
+#endif
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Checks that rte_lpm6c_delete_bulk_func fails gracefully for incorrect user
+ * input arguments
+ */
+static int
+test08_delete_bulk_invalid(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ips[10];
+	uint8_t depth[10];
+	int32_t status = 0;
+
+	memset(ips, 0, sizeof(ips));
+	memset(depth, 0, sizeof(depth));
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	/* rte_lpm6c_delete: lpm == NULL */
+	status = rte_lpm6c_delete_bulk_func(NULL, ips, depth, RTE_DIM(ips));
+	TEST_ASSERT(status < 0, "Assertion failed: status < 0");
+
+	/*Create valid lpm to use in rest of test. */
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	/* rte_lpm6c_delete: ip = NULL */
+	status = rte_lpm6c_delete_bulk_func(lpm, NULL, depth, RTE_DIM(ips));
+	TEST_ASSERT(status < 0, "Assertion failed: status < 0");
+
+	/* rte_lpm6c_delete: next_hop = NULL */
+	status = rte_lpm6c_delete_bulk_func(lpm, ips, NULL, RTE_DIM(ips));
+	TEST_ASSERT(status < 0, "Assertion failed: status < 0");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Call add, lookup and delete for a single rule with depth < 24.
+ * Check all the combinations for the first three bytes that result in a hit.
+ * Delete the rule and check that the same test returns a miss.
+ */
+static int
+test09_rule_depth_lt24(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip = RTE_IPV6_ADDR_UNSPEC;
+	struct rte_ipv6_addr ip_batch[UINT8_MAX];
+	int32_t exp_nh[UINT8_MAX];
+	uint8_t depth = 16;
+	uint32_t next_hop_add = 100;
+	int32_t status = 0;
+	uint8_t i;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	for (i = 0; i < UINT8_MAX; i++) {
+		ip.a[2] = i;
+		ip_batch[i] = ip;
+		exp_nh[i] = (int32_t)next_hop_add;
+	}
+	status = lpm6c_verify_lookup_bulk(lpm, ip_batch, exp_nh, UINT8_MAX);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	for (i = 0; i < UINT8_MAX; i++)
+		exp_nh[i] = -1;
+	status = lpm6c_verify_lookup_bulk(lpm, ip_batch, exp_nh, UINT8_MAX);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Adds max_rules + 1 and expects a failure. Deletes a rule, then adds
+ * another one and expects success.
+ */
+static int
+test10_max_rules(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip = RTE_IPV6_ADDR_UNSPEC;
+	uint8_t depth;
+	uint32_t next_hop_add = 100;
+	int32_t status = 0;
+	int i;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = 127,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	for (i = 1; i < 128; i++) {
+		depth = (uint8_t)i;
+		status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	}
+
+	depth = 128;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == -ENOSPC, "Assertion failed: status == -ENOSPC");
+
+	depth = 127;
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	depth = 128;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Creates an LPM table with a small number of tbl8s and exhaust them in the
+ * middle of the process of creating a rule.
+ */
+static int
+test11_tbl8_exhaust(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip = RTE_IPV6_ADDR_UNSPEC;
+	uint8_t depth;
+	uint32_t next_hop_add = 100;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = 3,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	depth = 128;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip.a[0] = 1;
+	depth = 25;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	depth = 33;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	depth = 41;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	depth = 49;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	depth = 64;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	depth = 80;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == -ENOSPC, "Assertion failed: status == -ENOSPC");
+	TEST_ASSERT(rte_lpm6c_used_rules(lpm) == 3,
+			"Assertion failed: rte_lpm6c_used_rules(lpm) == 3");
+	TEST_ASSERT(rte_lpm6c_tbl8_in_use(lpm) == 3,
+			"Assertion failed: rte_lpm6c_tbl8_in_use(lpm) == 3");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Creates an LPM table with a small number of tbl8s and exhaust them in the
+ * middle of the process of adding a rule when there is already an existing rule
+ * in that position and needs to be extended.
+ */
+static int
+test12_tbl8_exhaust_split(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip = RTE_IPV6_ADDR_UNSPEC;
+	uint8_t depth;
+	uint32_t next_hop_add = 100;
+	int32_t status = 0;
+
+	struct rte_ipv6_addr split_a;
+	struct rte_ipv6_addr split_b;
+	struct rte_ipv6_addr root_ip;
+
+	split_a = (struct rte_ipv6_addr)RTE_IPV6(0x0100, 0, 0x1122, 0x3344, 0, 0, 0, 0);
+	split_b = (struct rte_ipv6_addr)RTE_IPV6(0x0100, 0, 0x1199, 0x5566, 0, 0, 0, 0);
+	root_ip = (struct rte_ipv6_addr)RTE_IPV6(0x0200, 0, 0, 0, 0, 0, 0, 0);
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = 2,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	depth = 128;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip.a[0] = 1;
+	depth = 41;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	depth = 49;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == -ENOSPC, "Assertion failed: status == -ENOSPC");
+
+	/*
+	 * Verify 2-tbl8 split fails cleanly with 1 tbl8 free, 1-tbl8 split
+	 * succeeds, and 0-tbl8 operations (/24 add and rule update) still
+	 * succeed once the pool is full.
+	 */
+	rte_lpm6c_delete_all(lpm);
+
+	status = rte_lpm6c_add(lpm, &split_a, 64, 10);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	TEST_ASSERT(rte_lpm6c_tbl8_available(lpm) == 1,
+			"Assertion failed: rte_lpm6c_tbl8_available(lpm) == 1");
+
+	/* Diverges at byte 5: requires 2 tbl8s (intermediate + destination). */
+	status = rte_lpm6c_add(lpm, &split_b, 64, 20);
+	TEST_ASSERT(status == -ENOSPC, "Assertion failed: status == -ENOSPC");
+	TEST_ASSERT(rte_lpm6c_used_rules(lpm) == 1,
+			"Assertion failed: rte_lpm6c_used_rules(lpm) == 1");
+	TEST_ASSERT(rte_lpm6c_tbl8_in_use(lpm) == 1,
+			"Assertion failed: rte_lpm6c_tbl8_in_use(lpm) == 1");
+	status = lpm6c_verify_lookup(lpm, &split_a, 0, 10);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	/* Intermediate table is the destination table: requires 1 tbl8. */
+	status = rte_lpm6c_add(lpm, &split_a, 48, 30);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	TEST_ASSERT(rte_lpm6c_tbl8_available(lpm) == 0,
+			"Assertion failed: rte_lpm6c_tbl8_available(lpm) == 0");
+
+	/* Pool is now empty: updating an existing rule and adding /24 succeed. */
+	status = rte_lpm6c_add(lpm, &split_a, 64, 40);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	status = lpm6c_verify_lookup(lpm, &split_a, 0, 40);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_add(lpm, &root_ip, 24, 50);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	status = lpm6c_verify_lookup(lpm, &root_ip, 0, 50);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Creates an LPM table with max_rules = 2 and tries to add 3 rules.
+ * Delete one of the rules and tries to add the third one again.
+ */
+static int
+test13_max_rules_small(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip = RTE_IPV6_ADDR_UNSPEC;
+	uint8_t depth;
+	uint32_t next_hop_add = 100;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = 2,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	depth = 1;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	depth = 2;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	depth = 3;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == -ENOSPC, "Assertion failed: status == -ENOSPC");
+
+	depth = 2;
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	depth = 3;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Add 2^12 routes with different first 12 bits and depth 25.
+ * Add one more route with the same depth and check that results in a failure.
+ * After that delete the last rule and create the one that was attempted to be
+ * created. This checks tbl8 exhaustion.
+ */
+static int
+test14_tbl8_exhaust_d25(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip = RTE_IPV6_ADDR_UNSPEC;
+	uint8_t depth = 25;
+	uint32_t next_hop_add = 100;
+	int32_t status = 0;
+	int i;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = 256,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	for (i = 0; i < 256; i++) {
+		ip.a[0] = (uint8_t)i;
+		status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	}
+
+	ip.a[0] = 255;
+	ip.a[1] = 1;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == -ENOSPC, "Assertion failed: status == -ENOSPC");
+
+	ip.a[0] = 255;
+	ip.a[1] = 0;
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip.a[0] = 255;
+	ip.a[1] = 1;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Call add, lookup and delete for a single rule with depth = 24
+ */
+static int
+test15_rule_depth_24(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip = RTE_IPV6_ADDR_UNSPEC;
+	uint8_t depth = 24;
+	uint32_t next_hop_add = 100;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, -ENOENT, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Call add, lookup and delete for a single rule with depth > 24
+ */
+static int
+test16_rule_depth_gt24(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip = RTE_IPV6(0x0c0c, 0x0100, 0, 0, 0, 0, 0, 0);
+	uint8_t depth = 128;
+	uint32_t next_hop_add = 100;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, -ENOENT, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Use rte_lpm6c_add to add rules which effect only the second half of the lpm
+ * table. Use all possible depths ranging from 1..32. Set the next hop = to the
+ * depth. Check lookup hit for on every add and check for lookup miss on the
+ * first half of the lpm table after each add. Finally delete all rules going
+ * backwards (i.e. from depth = 32 ..1) and carry out a lookup after each
+ * delete. The lookup should return the next_hop_add value related to the
+ * previous depth value (i.e. depth -1).
+ */
+static int
+test17_depth_1_to_16(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip1 =
+		RTE_IPV6(0x7fff, 0xffff, 0xffff, 0xffff, 0xffff, 0xffff, 0xffff, 0xffff);
+	struct rte_ipv6_addr ip2 = RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	uint8_t depth;
+	uint32_t next_hop_add;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	/* Loop with rte_lpm6c_add. */
+	for (depth = 1; depth <= 16; depth++) {
+		/* Let the next_hop_add value = depth. Just for change. */
+		next_hop_add = depth;
+
+		status = rte_lpm6c_add(lpm, &ip2, depth, next_hop_add);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+		/* Check IP in first half of tbl24 which should be empty. */
+		status = lpm6c_verify_lookup(lpm, &ip1, -ENOENT, 0);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+		status = lpm6c_verify_lookup(lpm, &ip2, 0, next_hop_add);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	}
+
+	/* Loop with rte_lpm6c_delete. */
+	for (depth = 16; depth >= 1; depth--) {
+		next_hop_add = (depth - 1);
+
+		status = rte_lpm6c_delete(lpm, &ip2, depth);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+		if (depth != 1)
+			status = lpm6c_verify_lookup(lpm, &ip2, 0,
+					next_hop_add);
+		else
+			status = lpm6c_verify_lookup(lpm, &ip2, -ENOENT, 0);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+		status = lpm6c_verify_lookup(lpm, &ip1, -ENOENT, 0);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	}
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * - Add & lookup to hit invalid TBL24 entry
+ * - Add & lookup to hit valid TBL24 entry not extended
+ * - Add & lookup to hit valid extended TBL24 entry with invalid TBL8 entry
+ * - Add & lookup to hit valid extended TBL24 entry with valid TBL8 entry
+ */
+static int
+test18_tbl24_tbl8_hit(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip, ip_1, ip_2;
+	uint8_t depth, depth_1, depth_2;
+	uint32_t next_hop_add, next_hop_add_1, next_hop_add_2;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	/* Add & lookup to hit invalid TBL24 entry */
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	depth = 24;
+	next_hop_add = 100;
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, -ENOENT, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_delete_all(lpm);
+
+	/* Add & lookup to hit valid TBL24 entry not extended */
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	depth = 23;
+	next_hop_add = 100;
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	depth = 24;
+	next_hop_add = 101;
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	depth = 24;
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	depth = 23;
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, -ENOENT, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_delete_all(lpm);
+
+	/* Add & lookup to hit valid extended TBL24 entry with invalid TBL8
+	 * entry.
+	 */
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	depth = 32;
+	next_hop_add = 100;
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0x0005, 0, 0, 0, 0, 0, 0);
+	depth = 32;
+	next_hop_add = 101;
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	depth = 32;
+	next_hop_add = 100;
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, -ENOENT, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_delete_all(lpm);
+
+	/* Add & lookup to hit valid extended TBL24 entry with valid TBL8
+	 * entry
+	 */
+	ip_1 = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	depth_1 = 25;
+	next_hop_add_1 = 101;
+
+	ip_2 = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0x0005, 0, 0, 0, 0, 0, 0);
+	depth_2 = 32;
+	next_hop_add_2 = 102;
+
+	status = rte_lpm6c_add(lpm, &ip_1, depth_1, next_hop_add_1);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip_1, 0, next_hop_add_1);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_add(lpm, &ip_2, depth_2, next_hop_add_2);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip_2, 0, next_hop_add_2);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_delete(lpm, &ip_2, depth_2);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip_2, 0, next_hop_add_1);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_delete(lpm, &ip_1, depth_1);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip_1, -ENOENT, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * - Add rule that covers a TBL24 range previously invalid & lookup (& delete &
+ *   lookup)
+ * - Add rule that extends a TBL24 invalid entry & lookup (& delete & lookup)
+ * - Add rule that extends a TBL24 valid entry & lookup for both rules (&
+ *   delete & lookup)
+ * - Add rule that updates the next hop in TBL24 & lookup (& delete & lookup)
+ * - Add rule that updates the next hop in TBL8 & lookup (& delete & lookup)
+ * - Delete a rule that is not present in the TBL24 & lookup
+ * - Delete a rule that is not present in the TBL8 & lookup
+ */
+static int
+test19_rule_update_del(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip;
+	uint8_t depth;
+	uint32_t next_hop_add;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	/* Add rule that covers a TBL24 range previously invalid & lookup
+	 * (& delete & lookup)
+	 */
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	depth = 16;
+	next_hop_add = 100;
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, -ENOENT, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_delete_all(lpm);
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	depth = 25;
+	next_hop_add = 100;
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_delete_all(lpm);
+
+	/*
+	 * Add rule that extends a TBL24 valid entry & lookup for both rules
+	 * (& delete & lookup)
+	 */
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	depth = 24;
+	next_hop_add = 100;
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0x000a, 0, 0, 0, 0, 0, 0);
+	depth = 32;
+	next_hop_add = 101;
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	next_hop_add = 100;
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	depth = 24;
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, -ENOENT, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0x000a, 0, 0, 0, 0, 0, 0);
+	depth = 32;
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, -ENOENT, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_delete_all(lpm);
+
+	/*
+	 * Add rule that updates the next hop in TBL24 & lookup
+	 * (& delete & lookup)
+	 */
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	depth = 24;
+	next_hop_add = 100;
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	next_hop_add = 101;
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, -ENOENT, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_delete_all(lpm);
+
+	/*
+	 * Add rule that updates the next hop in TBL8 & lookup
+	 * (& delete & lookup)
+	 */
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	depth = 32;
+	next_hop_add = 100;
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	next_hop_add = 101;
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, -ENOENT, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_delete_all(lpm);
+
+	/* Delete a rule that is not present in the TBL24 & lookup */
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	depth = 24;
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status < 0, "Assertion failed: status < 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, -ENOENT, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_delete_all(lpm);
+
+	/* Delete a rule that is not present in the TBL8 & lookup */
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	depth = 32;
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status < 0, "Assertion failed: status < 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, -ENOENT, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Add two rules, lookup to hit the more specific one, lookup to hit the less
+ * specific one delete the less specific rule and lookup previous values again;
+ * add a more specific rule than the existing rule, lookup again
+ */
+static int
+test20_specific_rules(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip;
+	uint8_t depth;
+	uint32_t next_hop_add;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	depth = 24;
+	next_hop_add = 100;
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0x000a);
+	depth = 128;
+	next_hop_add = 101;
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	next_hop_add = 100;
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	depth = 24;
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, -ENOENT, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0x000a);
+	depth = 128;
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, -ENOENT, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Adds 3 rules and look them up through all lookup variants.
+ * Includes in the lookup a fourth IP address that won't match
+ * and checks that the result is as expected.
+ */
+static int
+test21_lookup_bulk(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip_batch[4];
+	int32_t exp_nh[4];
+	uint8_t depth;
+	uint32_t next_hop_add;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	ip_batch[0] = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0x0001, 0, 0, 0, 0, 0);
+	depth = 48;
+	next_hop_add = 100;
+
+	status = rte_lpm6c_add(lpm, &ip_batch[0], depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip_batch[1] = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0x0002, 0, 0, 0, 0, 0);
+	depth = 48;
+	next_hop_add = 101;
+
+	status = rte_lpm6c_add(lpm, &ip_batch[1], depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip_batch[2] = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0x0003, 0, 0, 0, 0, 0);
+	depth = 48;
+	next_hop_add = 102;
+
+	status = rte_lpm6c_add(lpm, &ip_batch[2], depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip_batch[3] = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0x0004, 0, 0, 0, 0, 0);
+
+	exp_nh[0] = 100;
+	exp_nh[1] = 101;
+	exp_nh[2] = 102;
+	exp_nh[3] = -1;
+
+	status = lpm6c_verify_lookup_bulk(lpm, ip_batch, exp_nh, 4);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Adds 5 rules and look them up.
+ * Use the delete_bulk function to delete two of them. Lookup again.
+ * Use the delete_bulk function to delete one more. Lookup again.
+ * Use the delete_bulk function to delete two more, one invalid. Lookup again.
+ * Use the delete_bulk function to delete the remaining one. Lookup again.
+ */
+static int
+test22_delete_bulk(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip_batch[5];
+	int32_t exp_nh[5];
+	uint8_t depth[5];
+	uint32_t next_hop_add;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	/* Adds 5 rules and look them up */
+
+	ip_batch[0] = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0x0001, 0, 0, 0, 0, 0);
+	depth[0] = 48;
+	next_hop_add = 101;
+
+	status = rte_lpm6c_add(lpm, &ip_batch[0], depth[0], next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip_batch[1] = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0x0002, 0, 0, 0, 0, 0);
+	depth[1] = 48;
+	next_hop_add = 102;
+
+	status = rte_lpm6c_add(lpm, &ip_batch[1], depth[1], next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip_batch[2] = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0x0003, 0, 0, 0, 0, 0);
+	depth[2] = 48;
+	next_hop_add = 103;
+
+	status = rte_lpm6c_add(lpm, &ip_batch[2], depth[2], next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip_batch[3] = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0x0004, 0, 0, 0, 0, 0);
+	depth[3] = 48;
+	next_hop_add = 104;
+
+	status = rte_lpm6c_add(lpm, &ip_batch[3], depth[3], next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip_batch[4] = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0x0005, 0, 0, 0, 0, 0);
+	depth[4] = 48;
+	next_hop_add = 105;
+
+	status = rte_lpm6c_add(lpm, &ip_batch[4], depth[4], next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	exp_nh[0] = 101;
+	exp_nh[1] = 102;
+	exp_nh[2] = 103;
+	exp_nh[3] = 104;
+	exp_nh[4] = 105;
+	status = lpm6c_verify_lookup_bulk(lpm, ip_batch, exp_nh, 5);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	/* Use the delete_bulk function to delete two of them. Lookup again */
+
+	status = rte_lpm6c_delete_bulk_func(lpm, &ip_batch[0], depth, 2);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	exp_nh[0] = -1;
+	exp_nh[1] = -1;
+	status = lpm6c_verify_lookup_bulk(lpm, ip_batch, exp_nh, 5);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	/* Use the delete_bulk function to delete one more. Lookup again */
+
+	status = rte_lpm6c_delete_bulk_func(lpm, &ip_batch[2], depth, 1);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	exp_nh[2] = -1;
+	status = lpm6c_verify_lookup_bulk(lpm, ip_batch, exp_nh, 5);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	/* Use the delete_bulk function to delete two, one invalid. Lookup again */
+
+	ip_batch[4] = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0x0006, 0, 0, 0, 0, 0);
+	status = rte_lpm6c_delete_bulk_func(lpm, &ip_batch[3], depth, 2);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	ip_batch[4] = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0x0005, 0, 0, 0, 0, 0);
+	exp_nh[3] = -1;
+	status = lpm6c_verify_lookup_bulk(lpm, ip_batch, exp_nh, 5);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	/* Use the delete_bulk function to delete the remaining one. Lookup again */
+
+	status = rte_lpm6c_delete_bulk_func(lpm, &ip_batch[4], depth, 1);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	exp_nh[4] = -1;
+	status = lpm6c_verify_lookup_bulk(lpm, ip_batch, exp_nh, 5);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Add an extended rule (i.e. depth greater than 24, lookup (hit), delete,
+ * lookup (miss) in a for loop of 30 times. This will check tbl8 extension
+ * and contraction.
+ */
+static int
+test23_tbl8_reuse(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	uint32_t i;
+	struct rte_ipv6_addr ip;
+	uint8_t depth;
+	uint32_t next_hop_add;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	ip = (struct rte_ipv6_addr)RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	depth = 128;
+	next_hop_add = 100;
+
+	for (i = 0; i < 30; i++) {
+		status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+		status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+		status = rte_lpm6c_delete(lpm, &ip, depth);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+		status = lpm6c_verify_lookup(lpm, &ip, -ENOENT, 0);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	}
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Sequence of operations for find existing lpm table
+ *
+ *  - create table
+ *  - find existing table: hit
+ *  - find non-existing table: miss
+ */
+static int
+test24_find_existing(void)
+{
+	struct rte_lpm6c *lpm = NULL, *result = NULL;
+	struct rte_lpm6c_config config;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = 256 * 32,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	/* Create lpm  */
+	lpm = rte_lpm6c_create("lpm_find_existing", SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	/* Try to find existing lpm */
+	result = rte_lpm6c_find_existing("lpm_find_existing");
+	TEST_ASSERT(result == lpm, "Assertion failed: result == lpm");
+
+	/* Try to find non-existing lpm */
+	result = rte_lpm6c_find_existing("lpm_find_non_existing");
+	TEST_ASSERT(result == NULL, "Assertion failed: result == NULL");
+
+	/* Cleanup. */
+	rte_lpm6c_delete_all(lpm);
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Add a set of random routes with random depths.
+ * Lookup different IP addresses that match the routes previously added.
+ * Checks that the next hop is the expected one.
+ * The routes, IP addresses and expected result for every case have been
+ * precalculated by using a python script and stored in a .h file.
+ */
+static int
+test25_large_table(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip;
+	struct rte_ipv6_addr ip_batch[7];
+	int32_t exp_nh[7];
+	uint32_t i;
+	unsigned int batch;
+	unsigned int k;
+	uint8_t depth;
+	uint32_t next_hop_add;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	for (i = 0; i < 1000; i++) {
+		ip = large_route_table[i].ip;
+		depth = large_route_table[i].depth;
+		next_hop_add = large_route_table[i].next_hop;
+		status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	}
+
+	/* generate large IPS table and expected next_hops */
+	generate_large_ips_table(1);
+
+	batch = 1;
+	i = 0;
+	while (i < 100000) {
+		if (batch > 100000 - i)
+			batch = 100000 - i;
+		for (k = 0; k < batch; k++) {
+			ip_batch[k] = large_ips_table[i + k].ip;
+			exp_nh[k] = (int32_t)large_ips_table[i + k].next_hop;
+		}
+		status = lpm6c_verify_lookup_bulk(lpm, ip_batch, exp_nh, batch);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+		i += batch;
+		batch = (batch % 7) + 1;
+	}
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Test for overwriting of tbl8:
+ *  - add rule /32 and lookup
+ *  - add new rule /24 and lookup
+ *	- add third rule /25 and lookup
+ *	- lookup /32 and /24 rule to ensure the table has not been overwritten.
+ */
+static int
+test26_tbl8_no_overwrite(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip_10_32 = RTE_IPV6(0x0a0a, 0x0a02, 0, 0, 0, 0, 0, 0);
+	struct rte_ipv6_addr ip_10_24 = RTE_IPV6(0x0a0a, 0x0a00, 0, 0, 0, 0, 0, 0);
+	struct rte_ipv6_addr ip_20_25 = RTE_IPV6(0x0a0a, 0x1402, 0, 0, 0, 0, 0, 0);
+	uint8_t d_ip_10_32 = 32;
+	uint8_t	d_ip_10_24 = 24;
+	uint8_t	d_ip_20_25 = 25;
+	uint32_t next_hop_ip_10_32 = 100;
+	uint32_t next_hop_ip_10_24 = 105;
+	uint32_t next_hop_ip_20_25 = 111;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	status = rte_lpm6c_add(lpm, &ip_10_32, d_ip_10_32, next_hop_ip_10_32);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip_10_32, 0, next_hop_ip_10_32);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_add(lpm, &ip_10_24, d_ip_10_24, next_hop_ip_10_24);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip_10_24, 0, next_hop_ip_10_24);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_add(lpm, &ip_20_25, d_ip_20_25, next_hop_ip_20_25);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip_20_25, 0, next_hop_ip_20_25);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip_10_32, 0, next_hop_ip_10_32);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip_10_24, 0, next_hop_ip_10_24);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Add a rule that reaches the end of the tree.
+ * Add a rule that is more generic than the first one.
+ * Check every possible combination that produces a match for the second rule.
+ * This tests tbl expansion.
+ */
+static int
+test27_tbl_expansion(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip =
+		RTE_IPV6(0x8080, 0x8080, 0x8080, 0x8080, 0x8080, 0x8080, 0x8080, 0);
+	struct rte_ipv6_addr ip_batch[256];
+	int32_t exp_nh[256];
+	uint8_t depth = 128;
+	uint32_t next_hop_add = 100;
+	int32_t status = 0;
+	int i, j;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	depth = 128;
+	next_hop_add = 128;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	depth = 112;
+	next_hop_add = 112;
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	for (i = 0; i < 256; i++) {
+		ip.a[14] = (uint8_t)i;
+		for (j = 0; j < 256; j++) {
+			ip.a[15] = (uint8_t)j;
+			ip_batch[j] = ip;
+			if (i == 0 && j == 0)
+				exp_nh[j] = 128;
+			else
+				exp_nh[j] = 112;
+		}
+		status = lpm6c_verify_lookup_bulk(lpm, ip_batch, exp_nh, 256);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	}
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Call add, lookup and delete for a single rule with maximum 21bit next_hop
+ * size.
+ * Check that next_hop returned from lookup is equal to provisioned value.
+ * Delete the rule and check that the same test returns a miss.
+ */
+static int
+test28_max_next_hop(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr ip = RTE_IPV6(0, 0, 0, 0, 0, 0, 0, 0);
+	uint8_t depth = 16;
+	uint32_t next_hop_add = 0x001FFFFF;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	status = rte_lpm6c_add(lpm, &ip, depth, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, 0, next_hop_add);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = rte_lpm6c_delete(lpm, &ip, depth);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = lpm6c_verify_lookup(lpm, &ip, -ENOENT, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+#ifdef RTE_LPM6C_X86_64_ASM
+/*
+ * The rules of test29, they are kept to make the addresses to look up of
+ * them and to delete them.
+ */
+struct asm_test_rule {
+	struct rte_ipv6_addr ip;
+	uint8_t depth;
+};
+
+static struct asm_test_rule asm_test_rules[2048];
+static unsigned int asm_test_nb_rules;
+
+static int
+asm_test_rule_add(struct rte_lpm6c *lpm, const struct rte_ipv6_addr *ip,
+		uint8_t depth, uint32_t next_hop)
+{
+	struct asm_test_rule *rule;
+
+	if (asm_test_nb_rules == RTE_DIM(asm_test_rules))
+		return -ENOSPC;
+
+	rule = &asm_test_rules[asm_test_nb_rules++];
+	rule->ip = *ip;
+	rule->depth = depth;
+
+	return rte_lpm6c_add(lpm, ip, depth, next_hop);
+}
+
+/* Invert a bit of the address, bit 0 is the most significant one. */
+static inline void
+asm_test_flip_bit(struct rte_ipv6_addr *ip, unsigned int bit)
+{
+	ip->a[bit / 8] ^= (uint8_t)(0x80 >> (bit % 8));
+}
+
+/*
+ * Addresses passed to asm_test_lookup() are also looked up in bursts:
+ * __rte_lpm6c_lookup_bulk_asm() (the inline assembly burst lookup) must match
+ * __rte_lpm6c_lookup_bulk() (the C burst lookup), and both must match the
+ * next hop from __rte_lpm6c_lookup() or -1 on miss.
+ *
+ * Burst sizes cycle through 1..ASM_TEST_BURST_MAX to exercise both the 4-way
+ * interleaved loop and the scalar tail across mixed address paths.
+ */
+#define ASM_TEST_BURST_MAX 67
+
+static struct rte_ipv6_addr asm_test_burst_ips[ASM_TEST_BURST_MAX];
+static int32_t asm_test_burst_exp[ASM_TEST_BURST_MAX];
+static unsigned int asm_test_burst_nb;
+static unsigned int asm_test_burst_size = 1;
+static unsigned int asm_test_nb_bursts;
+
+/* Look up buffered burst addresses and compare C vs. assembly bulk results. */
+static int
+asm_test_burst_flush(const struct rte_lpm6c *lpm)
+{
+	/* Extra sentinel element that must not be overwritten. */
+	int32_t next_hops[ASM_TEST_BURST_MAX + 1];
+	int32_t next_hops_asm[ASM_TEST_BURST_MAX + 1];
+	const unsigned int n = asm_test_burst_nb;
+	int status, status_asm;
+	unsigned int i, j;
+
+	asm_test_burst_nb = 0;
+	/* Advance to the next burst size. */
+	asm_test_burst_size = asm_test_burst_size % ASM_TEST_BURST_MAX + 1;
+	if (n == 0)
+		return 0;
+
+	for (i = 0; i <= n; i++) {
+		next_hops[i] = INT32_MIN;
+		next_hops_asm[i] = INT32_MIN;
+	}
+
+	status = __rte_lpm6c_lookup_bulk(lpm, asm_test_burst_ips, next_hops, n);
+	status_asm = __rte_lpm6c_lookup_bulk_asm(lpm, asm_test_burst_ips,
+			next_hops_asm, n);
+	asm_test_nb_bursts++;
+
+	if (status != 0 || status_asm != 0 || next_hops[n] != INT32_MIN ||
+			next_hops_asm[n] != INT32_MIN) {
+		printf("Burst of %u addresses: bulk status %d, bulk asm "
+				"status %d, sentinel element is "
+				"0x%x and 0x%x\n", n, status, status_asm,
+				(unsigned int)next_hops[n],
+				(unsigned int)next_hops_asm[n]);
+		return -1;
+	}
+
+	for (i = 0; i < n; i++) {
+		if (next_hops[i] == asm_test_burst_exp[i] &&
+				next_hops_asm[i] == asm_test_burst_exp[i])
+			continue;
+
+		printf("Burst of %u addresses, address %u ", n, i);
+		for (j = 0; j < RTE_IPV6_ADDR_SIZE; j++)
+			printf("%02x%s", asm_test_burst_ips[i].a[j],
+					(j % 2 == 1 && j != 15) ? ":" : "");
+		printf(": lookup %d, bulk %d, bulk asm %d\n",
+				asm_test_burst_exp[i], next_hops[i],
+				next_hops_asm[i]);
+		return -1;
+	}
+
+	return 0;
+}
+
+/*
+ * Compare the C single lookup (__rte_lpm6c_lookup) against the inline assembly
+ * lookup (__rte_lpm6c_lookup_asm). Both must return the same status and next
+ * hop on hits and misses.
+ *
+ * Pre-initialize next_hop variables to 0 because the C lookup leaves next_hop
+ * untouched on skipped-level misses with no fallback rule, whereas the
+ * assembly lookup writes 0.
+ *
+ * Also buffers each address for burst verification; call
+ * asm_test_burst_flush() before modifying rules.
+ */
+static int
+asm_test_lookup(const struct rte_lpm6c *lpm, const struct rte_ipv6_addr *ip,
+		unsigned int *nb_lookups, unsigned int *nb_hits)
+{
+	uint32_t next_hop = 0, next_hop_inl = 0;
+	int status, status_inl;
+	unsigned int i;
+
+	status = __rte_lpm6c_lookup(lpm, ip, &next_hop);
+	status_inl = __rte_lpm6c_lookup_asm(lpm, ip, &next_hop_inl);
+
+	(*nb_lookups)++;
+	if (status == 0)
+		(*nb_hits)++;
+
+	if (status == status_inl && next_hop == next_hop_inl) {
+		asm_test_burst_ips[asm_test_burst_nb] = *ip;
+		asm_test_burst_exp[asm_test_burst_nb] =
+				status == 0 ? (int32_t)next_hop : -1;
+		if (++asm_test_burst_nb >= asm_test_burst_size)
+			return asm_test_burst_flush(lpm);
+		return 0;
+	}
+
+	printf("Lookup of ");
+	for (i = 0; i < RTE_IPV6_ADDR_SIZE; i++)
+		printf("%02x%s", ip->a[i], (i % 2 == 1 && i != 15) ? ":" : "");
+	printf(": C status %d next hop 0x%x, "
+			"inline asm status %d next hop 0x%x\n",
+			status, next_hop, status_inl, next_hop_inl);
+
+	return -1;
+}
+
+/*
+ * Compare the lookups on the addresses that are inside of every rule,
+ * at its borders and outside of it, on the addresses of the large ips table
+ * and on random addresses.
+ */
+static int
+asm_test_lookup_all(const struct rte_lpm6c *lpm, unsigned int *nb_lookups,
+		unsigned int *nb_hits)
+{
+	struct rte_ipv6_addr ip;
+	unsigned int i, j, k;
+
+	*nb_lookups = 0;
+	*nb_hits = 0;
+
+	for (i = 0; i < asm_test_nb_rules; i++) {
+		const struct asm_test_rule *rule = &asm_test_rules[i];
+
+		/* the address of the rule */
+		if (asm_test_lookup(lpm, &rule->ip, nb_lookups, nb_hits) < 0)
+			return -1;
+
+		for (k = 0; k < 2; k++) {
+			/* inside of the rule: its prefix with a random tail */
+			for (j = 0; j < RTE_IPV6_ADDR_SIZE; j++)
+				ip.a[j] = (uint8_t)rte_rand();
+			mask_ip6_prefix(ip.a, rule->ip.a, rule->depth);
+			if (asm_test_lookup(lpm, &ip, nb_lookups, nb_hits) < 0)
+				return -1;
+
+			/* the first bit after the prefix is inverted */
+			if (rule->depth < RTE_IPV6_MAX_DEPTH) {
+				asm_test_flip_bit(&ip, rule->depth);
+				if (asm_test_lookup(lpm, &ip, nb_lookups,
+						nb_hits) < 0)
+					return -1;
+			}
+
+			/* outside of the rule: its last bit is inverted */
+			asm_test_flip_bit(&ip, rule->depth - 1);
+			if (asm_test_lookup(lpm, &ip, nb_lookups, nb_hits) < 0)
+				return -1;
+
+			/* one more bit of the prefix, any of them */
+			asm_test_flip_bit(&ip, rte_rand() % rule->depth);
+			if (asm_test_lookup(lpm, &ip, nb_lookups, nb_hits) < 0)
+				return -1;
+		}
+	}
+
+	for (i = 0; i < NUM_IPS_ENTRIES; i++) {
+		if (asm_test_lookup(lpm, &large_ips_table[i].ip, nb_lookups,
+				nb_hits) < 0)
+			return -1;
+	}
+
+	for (i = 0; i < 10000; i++) {
+		for (j = 0; j < RTE_IPV6_ADDR_SIZE; j++)
+			ip.a[j] = (uint8_t)rte_rand();
+		if (asm_test_lookup(lpm, &ip, nb_lookups, nb_hits) < 0)
+			return -1;
+	}
+
+	/* the addresses that are left, the rules may be changed after it */
+	return asm_test_burst_flush(lpm);
+}
+
+/* next hop of the rule of the given depth, it has high and low bits set */
+#define ASM_TEST_CHAIN_NH(depth) (((uint32_t)(depth) << 13) | (depth))
+
+/*
+ * Verify __rte_lpm6c_lookup_asm() against __rte_lpm6c_lookup(), and
+ * __rte_lpm6c_lookup_bulk_asm() against __rte_lpm6c_lookup_bulk() (see
+ * asm_test_burst_flush()).
+ *
+ * Exercises all trie path shapes: tbl24 rules, full depth chains without
+ * skipped levels, and path-compressed jumps requiring prefix comparison and
+ * less-specific fallback next hops.
+ *
+ * Verifies equivalence after adding rules, deleting half of them, covering
+ * the entire address space, and deleting all rules.
+ */
+static int
+test29_asm_lookup(void)
+{
+	static const struct rte_ipv6_addr chain_ip =
+		RTE_IPV6(0x2001, 0x0db8, 0x1234, 0x5678,
+			0x9abc, 0xdef0, 0x1357, 0x9bdf);
+	static const struct {
+		struct rte_ipv6_addr ip;
+		uint8_t depth;
+	} sparse[] = {
+		/* levels are skipped on the way to these rules */
+		{RTE_IPV6(0x2a02, 0x06b8, 0x0c0e, 0x0f11,
+			0x2233, 0x4455, 0x6677, 0x8899), 36},
+		{RTE_IPV6(0x2a02, 0x06b8, 0x0c0e, 0x0f11,
+			0x2233, 0x4455, 0x6677, 0x8899), 70},
+		{RTE_IPV6(0x2a02, 0x06b8, 0x0c0e, 0x0f11,
+			0x2233, 0x4455, 0x6677, 0x8899), 127},
+		/* they branch off the path above */
+		{RTE_IPV6(0x2a02, 0x06b8, 0x0c0e, 0x0f11,
+			0x2233, 0x4455, 0x6677, 0x0099), 128},
+		{RTE_IPV6(0x2a02, 0x06b8, 0x0c0e, 0x0f11,
+			0xffff, 0, 0, 0), 80},
+		{RTE_IPV6(0x2a02, 0x06b8, 0x0c0e, 0xff00, 0, 0, 0, 0), 56},
+		/* one jump from tbl24 to the last level */
+		{RTE_IPV6(0x2c0f, 0xf000, 0, 0, 0, 0, 0, 0x0001), 128},
+		{RTE_IPV6(0x2c0f, 0xf100, 0x0123, 0x4567,
+			0x89ab, 0xcdef, 0x0123, 0x4567), 128},
+		{RTE_IPV6(0x2c0f, 0xf100, 0x0123, 0x4567,
+			0x89ab, 0xcdef, 0x0123, 0x45e7), 128},
+		{RTE_IPV6(0x2c0f, 0xf200, 0x0123, 0x4567,
+			0x89ab, 0xcdef, 0, 0), 96},
+		/* rules that are kept in tbl24, and the ones next to them */
+		{RTE_IPV6(0x2400, 0, 0, 0, 0, 0, 0, 0), 12},
+		{RTE_IPV6(0x2600, 0x8000, 0, 0, 0, 0, 0, 0), 17},
+		{RTE_IPV6(0x2800, 0x1200, 0, 0, 0, 0, 0, 0), 24},
+		{RTE_IPV6(0x2800, 0x1400, 0, 0, 0, 0, 0, 0), 23},
+		{RTE_IPV6(0x2800, 0x1280, 0, 0, 0, 0, 0, 0), 25},
+		{RTE_IPV6(0x2800, 0x12c0, 0, 0, 0, 0, 0, 0), 32},
+		{RTE_IPV6(0x2800, 0x12c0, 0x8000, 0, 0, 0, 0, 0), 33},
+	};
+	static const struct rte_ipv6_addr cluster_ip =
+		RTE_IPV6(0x2001, 0, 0, 0, 0, 0, 0, 0);
+	static const uint8_t cluster_depths[] = { 32, 48, 64, 80, 128 };
+	static const struct rte_ipv6_addr half0 =
+		RTE_IPV6(0, 0, 0, 0, 0, 0, 0, 0);
+	static const struct rte_ipv6_addr half1 =
+		RTE_IPV6(0x8000, 0, 0, 0, 0, 0, 0, 0);
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_lpm6c_tbl_entry entry;
+	struct rte_ipv6_addr ip;
+	/* chain_ip with the bit i inverted, the last one is chain_ip */
+	struct rte_ipv6_addr chain_ips[RTE_IPV6_MAX_DEPTH + 1];
+	int32_t chain_hops[RTE_IPV6_MAX_DEPTH + 1];
+	uint32_t next_hop_return = 0, entry_val;
+	unsigned int i, k, depth, nb_lookups = 0, nb_hits = 0, nb_deleted;
+	int32_t status = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = MAX_RULES,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	/*
+	 * The lookup takes a table entry as a 32 bits number, the bit fields
+	 * must be where the lookup expects them to be.
+	 */
+	memset(&entry, 0, sizeof(entry));
+	entry.next_hop = 0x1FFFFF;
+	memcpy(&entry_val, &entry, sizeof(entry_val));
+	TEST_ASSERT(entry_val == 0x001FFFFF, "Assertion failed: entry_val == 0x001FFFFF");
+
+	memset(&entry, 0, sizeof(entry));
+	entry.depth = 0xFF;
+	memcpy(&entry_val, &entry, sizeof(entry_val));
+	TEST_ASSERT(entry_val == 0x1FE00000, "Assertion failed: entry_val == 0x1FE00000");
+
+	memset(&entry, 0, sizeof(entry));
+	entry.valid = 1;
+	memcpy(&entry_val, &entry, sizeof(entry_val));
+	TEST_ASSERT(entry_val == 0x20000000, "Assertion failed: entry_val == 0x20000000");
+
+	memset(&entry, 0, sizeof(entry));
+	entry.valid_group = 1;
+	memcpy(&entry_val, &entry, sizeof(entry_val));
+	TEST_ASSERT(entry_val == 0x40000000, "Assertion failed: entry_val == 0x40000000");
+
+	memset(&entry, 0, sizeof(entry));
+	entry.ext_entry = 1;
+	memcpy(&entry_val, &entry, sizeof(entry_val));
+	TEST_ASSERT(entry_val == 0x80000000, "Assertion failed: entry_val == 0x80000000");
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Assertion failed: lpm != NULL");
+
+	asm_test_nb_rules = 0;
+	asm_test_burst_nb = 0;
+	asm_test_burst_size = 1;
+	asm_test_nb_bursts = 0;
+	generate_large_ips_table(0);
+
+	/*
+	 * A rule of every depth along one address: there is a table at every
+	 * level and no level is skipped. The longest prefix an address matches
+	 * is known here, so the results are checked by their values.
+	 */
+	for (depth = 25; depth <= RTE_IPV6_MAX_DEPTH; depth++) {
+		status = asm_test_rule_add(lpm, &chain_ip, depth,
+				ASM_TEST_CHAIN_NH(depth));
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	}
+
+	status = __rte_lpm6c_lookup(lpm, &chain_ip, &next_hop_return);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	TEST_ASSERT(next_hop_return ==
+			ASM_TEST_CHAIN_NH(RTE_IPV6_MAX_DEPTH),
+			"Unexpected C next hop for chain_ip");
+
+	next_hop_return = 0;
+	status = __rte_lpm6c_lookup_asm(lpm, &chain_ip, &next_hop_return);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	TEST_ASSERT(next_hop_return ==
+			ASM_TEST_CHAIN_NH(RTE_IPV6_MAX_DEPTH),
+			"Unexpected asm next hop for chain_ip");
+
+	for (i = 0; i < RTE_IPV6_MAX_DEPTH; i++) {
+		/* the address differs in bit i, it matches the rule /i */
+		ip = chain_ip;
+		asm_test_flip_bit(&ip, i);
+
+		next_hop_return = 0;
+		status = __rte_lpm6c_lookup_asm(lpm, &ip, &next_hop_return);
+		if (i < 25) {
+			TEST_ASSERT(status == -ENOENT, "Assertion failed: status == -ENOENT");
+		} else {
+			TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+			TEST_ASSERT(next_hop_return ==
+					ASM_TEST_CHAIN_NH(i),
+					"Unexpected asm next hop for bit %u",
+					i);
+		}
+
+		status = asm_test_lookup(lpm, &ip, &nb_lookups, &nb_hits);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	}
+	status = asm_test_burst_flush(lpm);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	/*
+	 * The same addresses and chain_ip as one burst, the number of them is
+	 * not a multiple of four. The results are checked by their values.
+	 */
+	for (i = 0; i <= RTE_IPV6_MAX_DEPTH; i++) {
+		chain_ips[i] = chain_ip;
+		if (i < RTE_IPV6_MAX_DEPTH)
+			asm_test_flip_bit(&chain_ips[i], i);
+	}
+	status = __rte_lpm6c_lookup_bulk(lpm, chain_ips, chain_hops,
+			RTE_DIM(chain_ips));
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	for (i = 0; i <= RTE_IPV6_MAX_DEPTH; i++) {
+		if (i < 25)
+			TEST_ASSERT(chain_hops[i] == -1, "Assertion failed: chain_hops[i] == -1");
+		else
+			TEST_ASSERT(chain_hops[i] ==
+					(int32_t)ASM_TEST_CHAIN_NH(i),
+					"Unexpected bulk C hop at %u", i);
+	}
+
+	status = __rte_lpm6c_lookup_bulk_asm(lpm, chain_ips, chain_hops,
+			RTE_DIM(chain_ips));
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	for (i = 0; i <= RTE_IPV6_MAX_DEPTH; i++) {
+		if (i < 25)
+			TEST_ASSERT(chain_hops[i] == -1, "Assertion failed: chain_hops[i] == -1");
+		else
+			TEST_ASSERT(chain_hops[i] ==
+					(int32_t)ASM_TEST_CHAIN_NH(i),
+					"Unexpected bulk asm hop at %u", i);
+	}
+
+	/* a burst of no addresses, nothing is written */
+	chain_hops[0] = INT32_MIN;
+	status = __rte_lpm6c_lookup_bulk(lpm, chain_ips, chain_hops, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	TEST_ASSERT(chain_hops[0] == INT32_MIN, "Assertion failed: chain_hops[0] == INT32_MIN");
+
+	chain_hops[0] = INT32_MIN;
+	status = __rte_lpm6c_lookup_bulk_asm(lpm, chain_ips, chain_hops, 0);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	TEST_ASSERT(chain_hops[0] == INT32_MIN, "Assertion failed: chain_hops[0] == INT32_MIN");
+
+	/* The rules that make the lookup skip levels, and the ones in tbl24. */
+	for (i = 0; i < RTE_DIM(sparse); i++) {
+		status = asm_test_rule_add(lpm, &sparse[i].ip, sparse[i].depth,
+				0x100000 + i);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	}
+
+	/*
+	 * The prefixes test_lpm6c_perf_cmp.c measures the lookups with: they
+	 * differ in the last two bytes of the prefix only.
+	 */
+	for (k = 0; k < RTE_DIM(cluster_depths); k++) {
+		for (i = 0; i < 64; i++) {
+			const uint64_t rnd = rte_rand();
+
+			depth = cluster_depths[k];
+			ip = cluster_ip;
+			ip.a[depth / 8 - 2] = (uint8_t)rnd;
+			ip.a[depth / 8 - 1] = (uint8_t)(rnd >> 8);
+
+			status = asm_test_rule_add(lpm, &ip, depth,
+					(uint32_t)(rnd >> 16) & 0x1FFFFF);
+			TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+		}
+	}
+
+	status = asm_test_lookup_all(lpm, &nb_lookups, &nb_hits);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	/* there must be both hits and misses */
+	TEST_ASSERT(nb_hits > 0 && nb_hits < nb_lookups,
+			"Assertion failed: nb_hits > 0 && nb_hits < nb_lookups");
+
+	/* A large number of rules of different depths. */
+	for (i = 0; i < NUM_ROUTE_ENTRIES; i++) {
+		status = asm_test_rule_add(lpm, &large_route_table[i].ip,
+				large_route_table[i].depth,
+				large_route_table[i].next_hop);
+		TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	}
+
+	status = asm_test_lookup_all(lpm, &nb_lookups, &nb_hits);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	/* the large table has ::/1 and 8000::/1, every address matches a rule */
+	TEST_ASSERT(nb_hits == nb_lookups, "Assertion failed: nb_hits == nb_lookups");
+
+	/* Delete every second rule: tables are freed, entries are invalidated. */
+	nb_deleted = 0;
+	for (i = 0; i < asm_test_nb_rules; i += 2) {
+		/* a rule may be in the list twice, so a failure is not an error */
+		if (rte_lpm6c_delete(lpm, &asm_test_rules[i].ip,
+				asm_test_rules[i].depth) == 0)
+			nb_deleted++;
+	}
+	TEST_ASSERT(nb_deleted > asm_test_nb_rules / 4,
+			"Assertion failed: nb_deleted > asm_test_nb_rules / 4");
+
+	status = asm_test_lookup_all(lpm, &nb_lookups, &nb_hits);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	/* 8000::/1 is one of the deleted rules, so there are misses again */
+	TEST_ASSERT(nb_hits > 0 && nb_hits < nb_lookups,
+			"Assertion failed: nb_hits > 0 && nb_hits < nb_lookups");
+
+	/*
+	 * Two rules that cover the whole address space: every lookup is a hit,
+	 * and every table has the next hop of a less specific rule.
+	 */
+	status = asm_test_rule_add(lpm, &half0, 1, 0x1F0000);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	status = asm_test_rule_add(lpm, &half1, 1, 0x1F0001);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+
+	status = asm_test_lookup_all(lpm, &nb_lookups, &nb_hits);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	TEST_ASSERT(nb_hits == nb_lookups, "Assertion failed: nb_hits == nb_lookups");
+
+	/* No rules: every lookup is a miss. */
+	rte_lpm6c_delete_all(lpm);
+
+	status = asm_test_lookup_all(lpm, &nb_lookups, &nb_hits);
+	TEST_ASSERT(status == 0, "Assertion failed: status == 0");
+	TEST_ASSERT(nb_hits == 0, "Assertion failed: nb_hits == 0");
+
+	/* the bursts were of every size, more than once */
+	TEST_ASSERT(asm_test_nb_bursts > 2 * ASM_TEST_BURST_MAX,
+			"Assertion failed: asm_test_nb_bursts > 2 * ASM_TEST_BURST_MAX");
+
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+#else
+static int
+test29_asm_lookup(void)
+{
+	printf("Skipping %s: inline assembly lookup not enabled\n", __func__);
+	return TEST_SKIPPED;
+}
+#endif /* RTE_LPM6C_X86_64_ASM */
+
+static struct unit_test_suite lpm6c_tests = {
+	.suite_name = "lpm6c autotest",
+	.setup = NULL,
+	.teardown = NULL,
+	.unit_test_cases = {
+		TEST_CASE(test00_create_invalid),
+		TEST_CASE(test01_create_multi),
+		TEST_CASE(test02_free_multi),
+		TEST_CASE(test03_free_null),
+		TEST_CASE(test04_add_invalid),
+		TEST_CASE(test05_delete_invalid),
+		TEST_CASE(test06_lookup_invalid),
+		TEST_CASE(test07_lookup_bulk_invalid),
+		TEST_CASE(test08_delete_bulk_invalid),
+		TEST_CASE(test09_rule_depth_lt24),
+		TEST_CASE(test10_max_rules),
+		TEST_CASE(test11_tbl8_exhaust),
+		TEST_CASE(test12_tbl8_exhaust_split),
+		TEST_CASE(test13_max_rules_small),
+		TEST_CASE(test14_tbl8_exhaust_d25),
+		TEST_CASE(test15_rule_depth_24),
+		TEST_CASE(test16_rule_depth_gt24),
+		TEST_CASE(test17_depth_1_to_16),
+		TEST_CASE(test18_tbl24_tbl8_hit),
+		TEST_CASE(test19_rule_update_del),
+		TEST_CASE(test20_specific_rules),
+		TEST_CASE(test21_lookup_bulk),
+		TEST_CASE(test22_delete_bulk),
+		TEST_CASE(test23_tbl8_reuse),
+		TEST_CASE(test24_find_existing),
+		TEST_CASE(test25_large_table),
+		TEST_CASE(test26_tbl8_no_overwrite),
+		TEST_CASE(test27_tbl_expansion),
+		TEST_CASE(test28_max_next_hop),
+		TEST_CASE(test29_asm_lookup),
+		TEST_CASES_END()
+	}
+};
+
+/*
+ * Do all unit tests.
+ */
+static int
+test_lpm6c(void)
+{
+	return unit_test_suite_runner(&lpm6c_tests);
+}
+
+REGISTER_FAST_TEST(lpm6c_autotest, NOHUGE_OK, ASAN_OK, test_lpm6c);
diff --git a/app/test/test_lpm6c_perf.c b/app/test/test_lpm6c_perf.c
new file mode 100644
index 0000000000..f6dfdd2761
--- /dev/null
+++ b/app/test/test_lpm6c_perf.c
@@ -0,0 +1,214 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2016-2026 Alex Kiselev, alex at BisonRouter.com
+ */
+
+#include <stdio.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <rte_cycles.h>
+#include <rte_random.h>
+#include <rte_malloc.h>
+#include <rte_memory.h>
+#include <rte_lpm6c.h>
+
+#include "test.h"
+#include "test_lpm6_data.h"
+
+#define ITERATIONS (1 << 10)
+#define BATCH_SIZE 100000
+#define NUMBER_TBL8S (1 << 16)
+
+static void
+print_route_distribution(const struct rules_tbl_entry *table, uint32_t n)
+{
+	unsigned int i, j;
+
+	printf("Route distribution per prefix width:\n");
+	printf("DEPTH    QUANTITY (PERCENT)\n");
+	printf("---------------------------\n");
+
+	/* Count depths. */
+	for (i = 1; i <= 128; i++) {
+		unsigned int depth_counter = 0;
+		double percent_hits;
+
+		for (j = 0; j < n; j++)
+			if (table[j].depth == (uint8_t)i)
+				depth_counter++;
+
+		percent_hits = ((double)depth_counter)/((double)n) * 100;
+		printf("%.2u%15u (%.2f)\n", i, depth_counter, percent_hits);
+	}
+	printf("\n");
+}
+
+static int
+test_lpm6c_perf(void)
+{
+	struct rte_lpm6c *lpm = NULL;
+	struct rte_lpm6c_config config;
+	struct rte_ipv6_addr *ip_batch;
+	int32_t *next_hops;
+	uint64_t begin, total_time;
+	unsigned int i, j;
+	uint32_t next_hop_add = 0xAA, next_hop_return = 0;
+	int status = 0;
+	int64_t count = 0;
+
+	config = (struct rte_lpm6c_config){
+		.max_rules = 1000000,
+		.number_tbl8s = NUMBER_TBL8S,
+	};
+
+	printf("No. routes = %u\n", (unsigned int)NUM_ROUTE_ENTRIES);
+
+	print_route_distribution(large_route_table, (uint32_t)NUM_ROUTE_ENTRIES);
+
+	/* Only generate IPv6 address of each item in large IPS table,
+	 * here next_hop is not needed.
+	 */
+	generate_large_ips_table(0);
+
+	lpm = rte_lpm6c_create(__func__, SOCKET_ID_ANY, &config);
+	TEST_ASSERT(lpm != NULL, "Failed to create rte_lpm6c");
+
+	/* Measure add. */
+	begin = rte_rdtsc();
+
+	for (i = 0; i < NUM_ROUTE_ENTRIES; i++) {
+		if (rte_lpm6c_add(lpm, &large_route_table[i].ip,
+				large_route_table[i].depth, next_hop_add) == 0)
+			status++;
+	}
+	/* End Timer. */
+	total_time = rte_rdtsc() - begin;
+
+	printf("Unique added entries = %d\n", status);
+	printf("Average LPM Add: %g cycles\n",
+			(double)total_time / NUM_ROUTE_ENTRIES);
+
+	/* Measure single lookup (C). */
+	total_time = 0;
+	count = 0;
+
+	for (i = 0; i < ITERATIONS; i++) {
+		begin = rte_rdtsc();
+
+		for (j = 0; j < NUM_IPS_ENTRIES; j++) {
+			if (__rte_lpm6c_lookup(lpm, &large_ips_table[j].ip,
+					&next_hop_return) != 0)
+				count++;
+		}
+
+		total_time += rte_rdtsc() - begin;
+
+	}
+	printf("Average LPM Lookup: %.1f cycles (fails = %.1f%%)\n",
+			(double)total_time / ((double)ITERATIONS * BATCH_SIZE),
+			(count * 100.0) / (double)(ITERATIONS * BATCH_SIZE));
+
+#ifdef RTE_LPM6C_X86_64_ASM
+	/* Measure single lookup (inline assembly). */
+	total_time = 0;
+	count = 0;
+
+	for (i = 0; i < ITERATIONS; i++) {
+		begin = rte_rdtsc();
+
+		for (j = 0; j < NUM_IPS_ENTRIES; j++) {
+			if (__rte_lpm6c_lookup_asm(lpm,
+					&large_ips_table[j].ip,
+					&next_hop_return) != 0)
+				count++;
+		}
+
+		total_time += rte_rdtsc() - begin;
+	}
+	printf("Average LPM Lookup ASM: %.1f cycles (fails = %.1f%%)\n",
+			(double)total_time / ((double)ITERATIONS * BATCH_SIZE),
+			(count * 100.0) / (double)(ITERATIONS * BATCH_SIZE));
+#endif
+
+	/* Measure bulk lookup (C). */
+	total_time = 0;
+	count = 0;
+
+	ip_batch = rte_malloc(NULL, sizeof(*ip_batch) * NUM_IPS_ENTRIES,
+			RTE_CACHE_LINE_SIZE);
+	next_hops = rte_malloc(NULL, sizeof(*next_hops) * NUM_IPS_ENTRIES,
+			RTE_CACHE_LINE_SIZE);
+	if (ip_batch == NULL || next_hops == NULL) {
+		rte_free(next_hops);
+		rte_free(ip_batch);
+		rte_lpm6c_free(lpm);
+		printf("Failed to allocate bulk lookup arrays\n");
+		return TEST_FAILED;
+	}
+
+	for (i = 0; i < NUM_IPS_ENTRIES; i++)
+		ip_batch[i] = large_ips_table[i].ip;
+
+	for (i = 0; i < ITERATIONS; i++) {
+
+		/* Lookup per batch */
+		begin = rte_rdtsc();
+		__rte_lpm6c_lookup_bulk(lpm, ip_batch, next_hops,
+				NUM_IPS_ENTRIES);
+		total_time += rte_rdtsc() - begin;
+
+		for (j = 0; j < NUM_IPS_ENTRIES; j++)
+			if (next_hops[j] < 0)
+				count++;
+	}
+	printf("BULK LPM Lookup: %.1f cycles (fails = %.1f%%)\n",
+			(double)total_time / ((double)ITERATIONS * BATCH_SIZE),
+			(count * 100.0) / (double)(ITERATIONS * BATCH_SIZE));
+
+#ifdef RTE_LPM6C_X86_64_ASM
+	/* Measure bulk lookup (inline assembly). */
+	total_time = 0;
+	count = 0;
+
+	for (i = 0; i < ITERATIONS; i++) {
+
+		/* Lookup per batch */
+		begin = rte_rdtsc();
+		__rte_lpm6c_lookup_bulk_asm(lpm, ip_batch, next_hops,
+				NUM_IPS_ENTRIES);
+		total_time += rte_rdtsc() - begin;
+
+		for (j = 0; j < NUM_IPS_ENTRIES; j++)
+			if (next_hops[j] < 0)
+				count++;
+	}
+	printf("BULK LPM Lookup ASM: %.1f cycles (fails = %.1f%%)\n",
+			(double)total_time / ((double)ITERATIONS * BATCH_SIZE),
+			(count * 100.0) / (double)(ITERATIONS * BATCH_SIZE));
+#endif
+
+	/* Delete */
+	status = 0;
+	begin = rte_rdtsc();
+
+	for (i = 0; i < NUM_ROUTE_ENTRIES; i++) {
+		/* rte_lpm_delete(lpm, ip, depth) */
+		status += rte_lpm6c_delete(lpm, &large_route_table[i].ip,
+				large_route_table[i].depth);
+	}
+
+	total_time = rte_rdtsc() - begin;
+
+	printf("Average LPM Delete: %g cycles\n",
+			(double)total_time / NUM_ROUTE_ENTRIES);
+
+	rte_free(next_hops);
+	rte_free(ip_batch);
+	rte_lpm6c_delete_all(lpm);
+	rte_lpm6c_free(lpm);
+
+	return TEST_SUCCESS;
+}
+
+REGISTER_PERF_TEST(lpm6c_perf_autotest, test_lpm6c_perf);
diff --git a/app/test/test_lpm6c_perf_cmp.c b/app/test/test_lpm6c_perf_cmp.c
new file mode 100644
index 0000000000..f143ad5af9
--- /dev/null
+++ b/app/test/test_lpm6c_perf_cmp.c
@@ -0,0 +1,662 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2016-2026 Alex Kiselev, alex at BisonRouter.com
+ */
+
+#include <inttypes.h>
+#include <stdio.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
+#include <stdbool.h>
+#include <arpa/inet.h>
+
+#include <rte_cycles.h>
+#include <rte_random.h>
+#include <rte_malloc.h>
+#include <rte_memory.h>
+#include <rte_lpm6.h>
+#include <rte_lpm6c.h>
+#include <rte_fib6.h>
+#include <rte_hash.h>
+#include <rte_jhash.h>
+#include <rte_prefetch.h>
+
+#include "test.h"
+
+static inline void
+lpm6_test_addr_gen(uint64_t rnd, struct rte_ipv6_addr *ip, unsigned int offs)
+{
+	ip->a[offs] = (uint8_t)(rnd & 0xFF);
+	ip->a[offs + 1] = (uint8_t)((rnd & 0xFF00) >> 8);
+}
+
+static void
+lpm6_test_prefetch_test_data(unsigned int prefix_cnt,
+		const struct rte_ipv6_addr *ips)
+{
+	volatile uint64_t sum = 0;
+
+	for (unsigned int i = 0; i < prefix_cnt; i++) {
+		rte_prefetch0(&ips[i]);
+		sum += ips[i].a[RTE_IPV6_ADDR_SIZE - 1];
+	}
+}
+
+/*
+ * Convert a string to an ipv6 address
+ */
+static inline bool
+ipv6_str_to_addr(const char *ip6str, uint8_t *ip6)
+{
+	return inet_pton(AF_INET6, ip6str, ip6) == 1;
+}
+
+static __rte_noinline int
+rte_lpm6c_lookup_bulk_noinline_(const struct rte_lpm6c *lpm,
+		const struct rte_ipv6_addr *ips,
+		int32_t *next_hops, const unsigned int n)
+{
+	return __rte_lpm6c_lookup_bulk(lpm, ips, next_hops, n);
+}
+
+static __rte_noinline int
+rte_lpm6c_lookup_noinline_(const struct rte_lpm6c *lpm,
+		const struct rte_ipv6_addr *ip,
+		uint32_t *next_hop)
+{
+	return __rte_lpm6c_lookup(lpm, ip, next_hop);
+}
+
+#ifdef RTE_LPM6C_X86_64_ASM
+static __rte_noinline int
+rte_lpm6c_lookup_bulk_asm_noinline_(const struct rte_lpm6c *lpm,
+		const struct rte_ipv6_addr *ips,
+		int32_t *next_hops, const unsigned int n)
+{
+	return __rte_lpm6c_lookup_bulk_asm(lpm, ips, next_hops, n);
+}
+
+static __rte_noinline int
+rte_lpm6c_lookup_asm_noinline_(const struct rte_lpm6c *lpm,
+		const struct rte_ipv6_addr *ip,
+		uint32_t *next_hop)
+{
+	return __rte_lpm6c_lookup_asm(lpm, ip, next_hop);
+}
+#endif
+
+#define LPM_LOOKUP_TEST_BULK_SIZE 32
+#define LPM_LOOKUP_TEST_PREFIX_CNT (LPM_LOOKUP_TEST_BULK_SIZE * 2000)
+
+static int
+lpm6_prefix_test(unsigned int prefix_size)
+{
+	uint32_t max_rules = 524288;
+	struct rte_lpm6_config lpm_config;
+	struct rte_lpm6c_config lpmc_config;
+	struct rte_lpm6 *lpm;
+	struct rte_lpm6c *lpm_c;
+	uint8_t depth;
+	struct rte_ipv6_addr ip;
+
+	const unsigned int test_rounds = 10000;
+	const unsigned int prefix_cnt = LPM_LOOKUP_TEST_PREFIX_CNT;
+
+	/* IPv6 addresses to look up, prepared before the timed loops */
+	static struct rte_ipv6_addr ips[LPM_LOOKUP_TEST_PREFIX_CNT];
+	uint32_t next_hop_r, next_hop_cr;
+	int32_t next_hop_arr[LPM_LOOKUP_TEST_BULK_SIZE];
+	uint64_t *rand_ints;
+
+	uint64_t next_hop_fr;
+	uint64_t next_hop_fr_arr[LPM_LOOKUP_TEST_BULK_SIZE];
+	int ret, ret1, ret2, ret3;
+	int status;
+	volatile uint64_t cnt1, cnt2, cnt3, cnt4, cnt5;
+	uint64_t t1, t2, tsum1, tsum2, tsum3, tsum4, tsum5;
+#ifdef RTE_LPM6C_X86_64_ASM
+	uint32_t next_hop_ir;
+	int32_t next_hop_arr_asm[LPM_LOOKUP_TEST_BULK_SIZE];
+	int ret4;
+	volatile uint64_t cnt6, cnt7;
+	uint64_t tsum6, tsum7;
+#endif
+	unsigned int base;
+	unsigned int bulk_i;
+	unsigned int bulk_k;
+	struct rte_fib6 *fib6;
+	struct rte_fib6_conf config;
+	unsigned int socket_id;
+	unsigned int ip_offs;
+	bool warmup_run = true;
+	struct rte_hash *uniq_addr_ht;
+
+	static_assert(LPM_LOOKUP_TEST_PREFIX_CNT < UINT16_MAX,
+			"LPM_LOOKUP_TEST_PREFIX_CNT must fit in 16 bits");
+
+	status = TEST_FAILED;
+	fib6 = NULL;
+	lpm = NULL;
+	lpm_c = NULL;
+	uniq_addr_ht = NULL;
+	rand_ints = NULL;
+
+	printf("LPM6 prefix /%u tests\n", prefix_size);
+
+	ip_offs = prefix_size / 8 - 2;
+
+	/*
+	 * Initialize LPM structures
+	 */
+	config.type = RTE_FIB6_TRIE;
+	config.max_routes = (1 << 16) - 1;
+	config.rib_ext_sz = 0;
+	config.default_nh = 0;
+	config.trie.nh_sz = RTE_FIB6_TRIE_4B;
+	config.trie.num_tbl8 = (1 << 22);
+
+	socket_id = SOCKET_ID_ANY;
+	fib6 = rte_fib6_create("fib6", socket_id, &config);
+	if (fib6 == NULL) {
+		printf("Failed to create rte_fib6\n");
+		goto out;
+	}
+
+	lpm_config = (struct rte_lpm6_config){
+		.max_rules = max_rules,
+		.number_tbl8s = 800000,
+	};
+
+	lpmc_config = (struct rte_lpm6c_config){
+		.max_rules = max_rules,
+		.number_tbl8s = 800000,
+	};
+
+	lpm = rte_lpm6_create("test", socket_id, &lpm_config);
+	if (lpm == NULL) {
+		printf("Failed to create rte_lpm6\n");
+		goto out;
+	}
+
+	lpm_c = rte_lpm6c_create("test_c", socket_id, &lpmc_config);
+	if (lpm_c == NULL) {
+		printf("Failed to create rte_lpm6c\n");
+		goto out;
+	}
+
+	/*
+	 * Init prefixes
+	 */
+	ipv6_str_to_addr("2001::", ip.a);
+	depth = prefix_size;
+
+	const struct rte_hash_parameters hash_params = {
+		.entries = prefix_cnt * 1.3,
+		.key_len = sizeof(struct rte_ipv6_addr),
+		.hash_func = rte_jhash,
+		.hash_func_init_val = 0,
+		.name = "lpm6_test_uniq_add_tb",
+		.reserved = 0,
+		.socket_id = socket_id,
+		.extra_flag = 0,
+	};
+
+	uniq_addr_ht = rte_hash_create(&hash_params);
+	if (uniq_addr_ht == NULL) {
+		printf("Failed to create unique address hash table\n");
+		goto out;
+	}
+
+	rand_ints = rte_malloc(NULL, sizeof(*rand_ints) * prefix_cnt,
+			RTE_CACHE_LINE_SIZE);
+	if (rand_ints == NULL) {
+		printf("Failed to allocate rand_ints\n");
+		goto out;
+	}
+
+	/*
+	 * Populate LPMs
+	 */
+	for (unsigned int i = 0; i < prefix_cnt; i++) {
+		/* generate unique IPv6 addresses */
+		do {
+			rand_ints[i] = (uint64_t)rte_rand();
+			lpm6_test_addr_gen(rand_ints[i], &ip, ip_offs);
+		} while (rte_hash_lookup(uniq_addr_ht,
+				(const void *)ip.a) != -ENOENT);
+		ret = rte_hash_add_key(uniq_addr_ht, (const void *)ip.a);
+		if (ret < 0) {
+			printf("rte_hash_add_key failed at %u: %d\n", i, ret);
+			goto out;
+		}
+		ips[i] = ip;
+
+		ret = rte_lpm6c_add(lpm_c, &ip, depth, i + 1);
+		if (ret != 0) {
+			printf("rte_lpm6c_add failed at %u: %d\n", i, ret);
+			goto out;
+		}
+		ret = rte_lpm6_add(lpm, &ip, depth, i + 1);
+		if (ret != 0) {
+			printf("rte_lpm6_add failed at %u: %d\n", i, ret);
+			goto out;
+		}
+		ret = rte_fib6_add(fib6, &ip, depth, i + 1);
+		if (ret != 0) {
+			printf("rte_fib6_add failed at %u: %d\n", i, ret);
+			goto out;
+		}
+	}
+
+	/* Test correctness */
+	for (unsigned int i = 0; i < prefix_cnt; i++) {
+		lpm6_test_addr_gen(rand_ints[i], &ip, ip_offs);
+
+		ret1 = rte_lpm6_lookup(lpm, &ip, &next_hop_r);
+		ret2 = rte_lpm6c_lookup_noinline_(lpm_c, &ip, &next_hop_cr);
+		ret3 = rte_fib6_lookup_bulk(fib6, &ip, &next_hop_fr, 1);
+#ifdef RTE_LPM6C_X86_64_ASM
+		ret4 = rte_lpm6c_lookup_asm_noinline_(lpm_c, &ip,
+				  &next_hop_ir);
+#endif
+
+		if (ret1 != ret2 || ret3 != 0) {
+			printf("Lookup status mismatch at %u: "
+					"lpm6=%d, lpm6c=%d, fib6=%d\n",
+					i, ret1, ret2, ret3);
+			goto out;
+		}
+#ifdef RTE_LPM6C_X86_64_ASM
+		if (ret1 != ret4) {
+			printf("ASM lookup status mismatch at %u: "
+					"lpm6=%d, lpm6c_asm=%d\n",
+					i, ret1, ret4);
+			goto out;
+		}
+#endif
+		if (ret1 == 0) {
+			if (next_hop_r != next_hop_cr ||
+					next_hop_r != next_hop_fr) {
+				printf("Next hop mismatch at %u: "
+						"lpm6=%u, lpm6c=%u, fib6=%" PRIu64 "\n",
+						i, next_hop_r, next_hop_cr,
+						next_hop_fr);
+				goto out;
+			}
+#ifdef RTE_LPM6C_X86_64_ASM
+			if (next_hop_r != next_hop_ir) {
+				printf("ASM next hop mismatch at %u: "
+						"lpm6=%u, lpm6c_asm=%u\n",
+						i, next_hop_r, next_hop_ir);
+				goto out;
+			}
+#endif
+		}
+	}
+
+	/* Test bulk lookup correctness */
+	for (bulk_k = 0; bulk_k < prefix_cnt / LPM_LOOKUP_TEST_BULK_SIZE;
+			bulk_k++) {
+		base = bulk_k * LPM_LOOKUP_TEST_BULK_SIZE;
+		ret = rte_lpm6c_lookup_bulk_noinline_(lpm_c, &ips[base],
+				next_hop_arr, LPM_LOOKUP_TEST_BULK_SIZE);
+		if (ret != 0) {
+			printf("rte_lpm6c_lookup_bulk failed at %u: %d\n",
+					base, ret);
+			goto out;
+		}
+#ifdef RTE_LPM6C_X86_64_ASM
+		ret4 = rte_lpm6c_lookup_bulk_asm_noinline_(lpm_c, &ips[base],
+				next_hop_arr_asm, LPM_LOOKUP_TEST_BULK_SIZE);
+		if (ret4 != 0) {
+			printf("rte_lpm6c_lookup_bulk_asm failed at %u: %d\n",
+					base, ret4);
+			goto out;
+		}
+#endif
+		for (bulk_i = 0; bulk_i < LPM_LOOKUP_TEST_BULK_SIZE; bulk_i++) {
+			ret1 = rte_lpm6_lookup(lpm, &ips[base + bulk_i],
+					&next_hop_r);
+			if (ret1 == 0) {
+				if (next_hop_arr[bulk_i] !=
+						(int32_t)next_hop_r) {
+					printf("Bulk C next hop mismatch at %u: "
+							"got %d, exp %u\n",
+							base + bulk_i,
+							next_hop_arr[bulk_i],
+							next_hop_r);
+					goto out;
+				}
+#ifdef RTE_LPM6C_X86_64_ASM
+				if (next_hop_arr_asm[bulk_i] !=
+						(int32_t)next_hop_r) {
+					printf("Bulk ASM next hop mismatch at %u: "
+							"got %d, exp %u\n",
+							base + bulk_i,
+							next_hop_arr_asm[bulk_i],
+							next_hop_r);
+					goto out;
+				}
+#endif
+			} else {
+				if (next_hop_arr[bulk_i] != -1) {
+					printf("Bulk C miss mismatch at %u: "
+							"got %d, exp -1\n",
+							base + bulk_i,
+							next_hop_arr[bulk_i]);
+					goto out;
+				}
+#ifdef RTE_LPM6C_X86_64_ASM
+				if (next_hop_arr_asm[bulk_i] != -1) {
+					printf("Bulk ASM miss mismatch at %u: "
+							"got %d, exp -1\n",
+							base + bulk_i,
+							next_hop_arr_asm[bulk_i]);
+					goto out;
+				}
+#endif
+			}
+		}
+	}
+
+	/*
+	 * Lookup performance tests
+	 */
+	tsum1 = 0;
+	tsum2 = 0;
+	tsum3 = 0;
+	tsum4 = 0;
+	tsum5 = 0;
+#ifdef RTE_LPM6C_X86_64_ASM
+	tsum6 = 0;
+	tsum7 = 0;
+#endif
+
+	for (unsigned int j = 0; j < test_rounds; j++) {
+		/*
+		 * LPM6
+		 */
+		lpm6_test_prefetch_test_data(prefix_cnt, ips);
+		cnt1 = 0;
+
+		if (warmup_run) {
+			for (unsigned int i = 0; i < prefix_cnt; i++) {
+				next_hop_r = 0;
+				rte_lpm6_lookup(lpm, &ips[i], &next_hop_r);
+				cnt1 += next_hop_r;
+			}
+		}
+
+		t1 = rte_rdtsc();
+		for (unsigned int i = 0; i < prefix_cnt; i++) {
+			next_hop_r = 0;
+			rte_lpm6_lookup(lpm, &ips[i], &next_hop_r);
+			cnt1 += next_hop_r;
+		}
+		t2 = rte_rdtsc();
+		tsum1 += t2 - t1;
+
+		/*
+		 * LPM6 compressed
+		 */
+		lpm6_test_prefetch_test_data(prefix_cnt, ips);
+		cnt2 = 0;
+
+		if (warmup_run) {
+			for (unsigned int i = 0; i < prefix_cnt; i++) {
+				next_hop_r = 0;
+				rte_lpm6c_lookup_noinline_(lpm_c, &ips[i], &next_hop_r);
+				cnt2 += next_hop_r;
+			}
+		}
+
+		t1 = rte_rdtsc();
+		for (unsigned int i = 0; i < prefix_cnt; i++) {
+			next_hop_r = 0;
+			rte_lpm6c_lookup_noinline_(lpm_c, &ips[i], &next_hop_r);
+			cnt2 += next_hop_r;
+		}
+		t2 = rte_rdtsc();
+		tsum2 += t2 - t1;
+
+#ifdef RTE_LPM6C_X86_64_ASM
+		/*
+		 * LPM6 compressed (inline assembly), called via a noinline
+		 * wrapper to match the C lookup call boundary.
+		 */
+		lpm6_test_prefetch_test_data(prefix_cnt, ips);
+		cnt6 = 0;
+
+		if (warmup_run) {
+			for (unsigned int i = 0; i < prefix_cnt; i++) {
+				next_hop_r = 0;
+				rte_lpm6c_lookup_asm_noinline_(lpm_c, &ips[i],
+						  &next_hop_r);
+				cnt6 += next_hop_r;
+			}
+		}
+
+		t1 = rte_rdtsc();
+		for (unsigned int i = 0; i < prefix_cnt; i++) {
+			next_hop_r = 0;
+			rte_lpm6c_lookup_asm_noinline_(lpm_c, &ips[i],
+					  &next_hop_r);
+			cnt6 += next_hop_r;
+		}
+		t2 = rte_rdtsc();
+		tsum6 += t2 - t1;
+#endif
+
+		/*
+		 * LPM6 compressed bulk
+		 */
+		lpm6_test_prefetch_test_data(prefix_cnt, ips);
+		cnt5 = 0;
+
+		if (warmup_run) {
+			for (unsigned int k = 0; k < prefix_cnt / LPM_LOOKUP_TEST_BULK_SIZE; k++) {
+				rte_lpm6c_lookup_bulk_noinline_(lpm_c,
+						  &ips[k * LPM_LOOKUP_TEST_BULK_SIZE], next_hop_arr,
+						  LPM_LOOKUP_TEST_BULK_SIZE);
+				for (unsigned int i = 0; i < LPM_LOOKUP_TEST_BULK_SIZE; i++)
+					cnt5 += next_hop_arr[i];
+			}
+		}
+
+		t1 = rte_rdtsc();
+		for (unsigned int k = 0; k < prefix_cnt / LPM_LOOKUP_TEST_BULK_SIZE; k++) {
+			rte_lpm6c_lookup_bulk_noinline_(lpm_c,
+					  &ips[k * LPM_LOOKUP_TEST_BULK_SIZE], next_hop_arr,
+					  LPM_LOOKUP_TEST_BULK_SIZE);
+			for (unsigned int i = 0; i < LPM_LOOKUP_TEST_BULK_SIZE; i++)
+				cnt5 += next_hop_arr[i];
+		}
+		t2 = rte_rdtsc();
+		tsum5 += t2 - t1;
+
+#ifdef RTE_LPM6C_X86_64_ASM
+		/*
+		 * LPM6 compressed bulk (inline assembly).
+		 */
+		lpm6_test_prefetch_test_data(prefix_cnt, ips);
+		cnt7 = 0;
+
+		if (warmup_run) {
+			for (unsigned int k = 0; k < prefix_cnt / LPM_LOOKUP_TEST_BULK_SIZE; k++) {
+				rte_lpm6c_lookup_bulk_asm_noinline_(lpm_c,
+						  &ips[k * LPM_LOOKUP_TEST_BULK_SIZE], next_hop_arr,
+						  LPM_LOOKUP_TEST_BULK_SIZE);
+				for (unsigned int i = 0; i < LPM_LOOKUP_TEST_BULK_SIZE; i++)
+					cnt7 += next_hop_arr[i];
+			}
+		}
+
+		t1 = rte_rdtsc();
+		for (unsigned int k = 0; k < prefix_cnt / LPM_LOOKUP_TEST_BULK_SIZE; k++) {
+			rte_lpm6c_lookup_bulk_asm_noinline_(lpm_c,
+					  &ips[k * LPM_LOOKUP_TEST_BULK_SIZE], next_hop_arr,
+					  LPM_LOOKUP_TEST_BULK_SIZE);
+			for (unsigned int i = 0; i < LPM_LOOKUP_TEST_BULK_SIZE; i++)
+				cnt7 += next_hop_arr[i];
+		}
+		t2 = rte_rdtsc();
+		tsum7 += t2 - t1;
+#endif
+
+		/*
+		 * FIB
+		 */
+		lpm6_test_prefetch_test_data(prefix_cnt, ips);
+		cnt3 = 0;
+
+		if (warmup_run) {
+			for (unsigned int i = 0; i < prefix_cnt; i++) {
+				next_hop_fr = 0;
+				rte_fib6_lookup_bulk(fib6, &ips[i], &next_hop_fr, 1);
+				cnt3 += next_hop_fr;
+			}
+		}
+
+		t1 = rte_rdtsc();
+		for (unsigned int i = 0; i < prefix_cnt; i++) {
+			next_hop_fr = 0;
+			rte_fib6_lookup_bulk(fib6, &ips[i], &next_hop_fr, 1);
+			cnt3 += next_hop_fr;
+		}
+		t2 = rte_rdtsc();
+		tsum3 += t2 - t1;
+
+		/*
+		 * FIB bulk
+		 */
+		lpm6_test_prefetch_test_data(prefix_cnt, ips);
+		cnt4 = 0;
+
+		if (warmup_run) {
+			for (unsigned int k = 0;
+					k < prefix_cnt / LPM_LOOKUP_TEST_BULK_SIZE;
+					k++) {
+				ret3 = rte_fib6_lookup_bulk(fib6,
+						&ips[k * LPM_LOOKUP_TEST_BULK_SIZE],
+						next_hop_fr_arr,
+						LPM_LOOKUP_TEST_BULK_SIZE);
+				for (unsigned int i = 0;
+						i < LPM_LOOKUP_TEST_BULK_SIZE;
+						i++)
+					cnt4 += next_hop_fr_arr[i];
+				if (unlikely(ret3 != 0)) {
+					printf("FIB bulk warmup failed: %d\n",
+							ret3);
+					goto out;
+				}
+			}
+		}
+
+		t1 = rte_rdtsc();
+		for (unsigned int k = 0;
+				k < prefix_cnt / LPM_LOOKUP_TEST_BULK_SIZE;
+				k++) {
+			ret3 = rte_fib6_lookup_bulk(fib6,
+					&ips[k * LPM_LOOKUP_TEST_BULK_SIZE],
+					next_hop_fr_arr,
+					LPM_LOOKUP_TEST_BULK_SIZE);
+			for (unsigned int i = 0;
+					i < LPM_LOOKUP_TEST_BULK_SIZE; i++)
+				cnt4 += next_hop_fr_arr[i];
+			if (unlikely(ret3 != 0)) {
+				printf("FIB bulk lookup failed: %d\n", ret3);
+				goto out;
+			}
+		}
+		t2 = rte_rdtsc();
+		tsum4 += t2 - t1;
+	}
+
+	if (cnt1 != cnt2 || cnt1 != cnt3 || cnt1 != cnt4 || cnt1 != cnt5) {
+		printf("Benchmark checksum mismatch: "
+				"lpm6=%" PRIu64 ", lpm6c=%" PRIu64
+				", fib6=%" PRIu64 ", fib6_vec=%" PRIu64
+				", lpm6c_vec=%" PRIu64 "\n",
+				cnt1, cnt2, cnt3, cnt4, cnt5);
+		goto out;
+	}
+#ifdef RTE_LPM6C_X86_64_ASM
+	if (cnt1 != cnt6 || cnt1 != cnt7) {
+		printf("ASM benchmark checksum mismatch: "
+				"lpm6=%" PRIu64 ", lpm6c_asm=%" PRIu64
+				", lpm6c_vec_asm=%" PRIu64 "\n",
+				cnt1, cnt6, cnt7);
+		goto out;
+	}
+
+	printf("Speedup vs LPM6: LPM6c %.3fx, "
+			  "LPM6c ASM %.3fx, LPM6c VEC %.3fx, "
+			  "LPM6c VEC ASM %.3fx, "
+			  "FIB %.3fx, FIB VEC %.3fx\n",
+			  (double)tsum1 / tsum2,
+			  (double)tsum1 / tsum6,
+			  (double)tsum1 / tsum5,
+			  (double)tsum1 / tsum7,
+			  (double)tsum1 / tsum3,
+			  (double)tsum1 / tsum4);
+	printf("Cycles per lookup: LPM6c %.2f, "
+			  "LPM6c ASM %.2f, "
+			  "ASM speedup vs LPM6c %.3fx\n",
+			  (double)tsum2 / ((double)test_rounds * prefix_cnt),
+			  (double)tsum6 / ((double)test_rounds * prefix_cnt),
+			  (double)tsum2 / tsum6);
+	printf("Cycles per bulk lookup: LPM6c VEC %.2f, LPM6c VEC ASM %.2f, "
+			  "FIB VEC %.2f, VEC ASM speedup vs LPM6c VEC %.3fx\n",
+			  (double)tsum5 / ((double)test_rounds * prefix_cnt),
+			  (double)tsum7 / ((double)test_rounds * prefix_cnt),
+			  (double)tsum4 / ((double)test_rounds * prefix_cnt),
+			  (double)tsum5 / tsum7);
+#else
+	printf("Speedup vs LPM6: LPM6c %.3fx, LPM6c VEC %.3fx, "
+			  "FIB %.3fx, FIB VEC %.3fx\n",
+			  (double)tsum1 / tsum2,
+			  (double)tsum1 / tsum5,
+			  (double)tsum1 / tsum3,
+			  (double)tsum1 / tsum4);
+	printf("Cycles per lookup: LPM6c %.2f\n",
+			  (double)tsum2 / ((double)test_rounds * prefix_cnt));
+	printf("Cycles per bulk lookup: LPM6c VEC %.2f, FIB VEC %.2f\n",
+			  (double)tsum5 / ((double)test_rounds * prefix_cnt),
+			  (double)tsum4 / ((double)test_rounds * prefix_cnt));
+#endif
+
+	status = TEST_SUCCESS;
+
+out:
+	rte_free(rand_ints);
+	rte_lpm6_free(lpm);
+	rte_lpm6c_free(lpm_c);
+	rte_fib6_free(fib6);
+	rte_hash_free(uniq_addr_ht);
+
+	return status;
+}
+
+static int
+test_lpm6c_perf_cmp(void)
+{
+	static const unsigned int prefixes[] = { 32, 48, 64, 80, 128 };
+	unsigned int cnt;
+	unsigned int i;
+	unsigned int p;
+
+	cnt = 1;
+	printf("Starting LPM6c performance comparison tests\n");
+
+	for (p = 0; p < RTE_DIM(prefixes); p++) {
+		for (i = 1; i <= cnt; i++) {
+			printf("=== run %u/%u ===\n", i, prefixes[p]);
+			if (lpm6_prefix_test(prefixes[p]) != TEST_SUCCESS)
+				return TEST_FAILED;
+		}
+	}
+
+	return TEST_SUCCESS;
+}
+
+REGISTER_PERF_TEST(lpm6c_perf_cmp_autotest, test_lpm6c_perf_cmp);
diff --git a/app/test/test_lpm6c_stress.c b/app/test/test_lpm6c_stress.c
new file mode 100644
index 0000000000..bc4e082903
--- /dev/null
+++ b/app/test/test_lpm6c_stress.c
@@ -0,0 +1,480 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2016-2026 Alex Kiselev, alex at BisonRouter.com
+ */
+
+#include <errno.h>
+#include <inttypes.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <rte_common.h>
+#include <rte_ip6.h>
+#include <rte_lpm6.h>
+#include <rte_lpm6c.h>
+#include <rte_memory.h>
+
+#include "test.h"
+
+#define STRESS_MAX_RULES            524288
+#define STRESS_NUMBER_TBL8S         200000
+#define STRESS_PREF_CAP             100000
+#define STRESS_OPS                  100000
+#define STRESS_FULL_VERIFY_INTERVAL 5000
+#define STRESS_STORED_LOOKUPS       100
+#define STRESS_EXTRA_RANDOM_LOOKUPS 100
+#define STRESS_MIN_DEPTH            16
+#define STRESS_MAX_DEPTH            42
+#define STRESS_BULK_MIN             1
+#define STRESS_BULK_MAX             7
+#define STRESS_RNG_SEED             0x12345678u
+
+struct stress_prefix {
+	struct rte_ipv6_addr ip;
+	uint32_t nh;
+	uint8_t depth;
+};
+
+struct prefix_pool {
+	struct stress_prefix *entries;
+	uint32_t len;
+	uint32_t cap;
+};
+
+static uint32_t
+xorshift32(uint32_t *state)
+{
+	uint32_t x;
+
+	x = *state;
+	x ^= x << 13;
+	x ^= x >> 17;
+	x ^= x << 5;
+	*state = x;
+	return x;
+}
+
+static void
+random_ipv6(struct rte_ipv6_addr *ip, uint32_t *rng)
+{
+	uint32_t v;
+	unsigned int i;
+
+	for (i = 0; i < 4; i++) {
+		v = xorshift32(rng);
+		memcpy(&ip->a[i * 4], &v, sizeof(v));
+	}
+}
+
+static void
+random_prefix16_42(struct rte_ipv6_addr *ip, uint8_t *depth, uint32_t *rng)
+{
+	uint32_t span;
+
+	span = STRESS_MAX_DEPTH - STRESS_MIN_DEPTH + 1;
+	random_ipv6(ip, rng);
+	*depth = (uint8_t)(STRESS_MIN_DEPTH + (xorshift32(rng) % span));
+	rte_ipv6_addr_mask(ip, *depth);
+}
+
+static int
+prefix_pool_init(struct prefix_pool *pool, uint32_t cap)
+{
+	pool->entries = calloc(cap, sizeof(struct stress_prefix));
+	if (pool->entries == NULL)
+		return -ENOMEM;
+
+	pool->len = 0;
+	pool->cap = cap;
+	return 0;
+}
+
+static void
+prefix_pool_free(struct prefix_pool *pool)
+{
+	free(pool->entries);
+	pool->entries = NULL;
+	pool->len = 0;
+	pool->cap = 0;
+}
+
+static struct stress_prefix *
+prefix_pool_add(struct prefix_pool *pool)
+{
+	struct stress_prefix *p;
+
+	if (pool->len == pool->cap)
+		return NULL;
+
+	p = &pool->entries[pool->len];
+	pool->len++;
+	return p;
+}
+
+static int
+prefix_pool_delete_at(struct prefix_pool *pool, uint32_t idx,
+		struct rte_lpm6c *dut, struct rte_lpm6 *ref)
+{
+	struct stress_prefix *p;
+	int ret1;
+	int ret2;
+
+	p = &pool->entries[idx];
+	ret1 = rte_lpm6c_delete(dut, &p->ip, p->depth);
+	ret2 = rte_lpm6_delete(ref, &p->ip, p->depth);
+	if (ret1 != ret2 || (ret1 != 0 && ret1 != -ENOENT)) {
+		printf("Delete mismatch for " RTE_IPV6_ADDR_FMT
+				"/%u: dut=%d, ref=%d\n",
+				RTE_IPV6_ADDR_SPLIT(&p->ip), p->depth,
+				ret1, ret2);
+		return -1;
+	}
+
+	pool->len--;
+	if (idx != pool->len)
+		pool->entries[idx] = pool->entries[pool->len];
+
+	return 0;
+}
+
+static int
+prefix_pool_delete_random(struct prefix_pool *pool, struct rte_lpm6c *dut,
+		struct rte_lpm6 *ref, uint32_t *rng)
+{
+	uint32_t idx;
+
+	if (pool->len == 0)
+		return 0;
+
+	idx = xorshift32(rng) % pool->len;
+	return prefix_pool_delete_at(pool, idx, dut, ref);
+}
+
+static unsigned int
+random_bulk_size(uint32_t *rng, uint32_t remaining)
+{
+	unsigned int span;
+	unsigned int n;
+
+	span = STRESS_BULK_MAX - STRESS_BULK_MIN + 1;
+	n = STRESS_BULK_MIN + (xorshift32(rng) % span);
+	if (n > remaining)
+		n = remaining;
+	return n;
+}
+
+static int
+verify_lookup_batch(const struct rte_lpm6c *dut, const struct rte_lpm6 *ref,
+		const struct rte_ipv6_addr *ips, unsigned int n,
+		uint64_t op, const char *phase)
+{
+	int32_t exp_bulk[STRESS_BULK_MAX];
+	int32_t bulk_c[STRESS_BULK_MAX + 1];
+#ifdef RTE_LPM6C_X86_64_ASM
+	int32_t bulk_asm[STRESS_BULK_MAX + 1];
+	uint32_t nh_asm;
+	int r_asm;
+#endif
+	uint32_t nh_ref;
+	uint32_t nh_c;
+	int r_ref;
+	int r_c;
+	int ret;
+	unsigned int j;
+
+	for (j = 0; j < n; j++) {
+		nh_ref = 0;
+		r_ref = rte_lpm6_lookup(ref, &ips[j], &nh_ref);
+		exp_bulk[j] = r_ref == 0 ? (int32_t)nh_ref : -1;
+
+		nh_c = 0;
+		r_c = __rte_lpm6c_lookup(dut, &ips[j], &nh_c);
+		if (r_c != r_ref || (r_ref == 0 && nh_c != nh_ref)) {
+			printf("__rte_lpm6c_lookup mismatch (%s, op=%" PRIu64
+					", lane=%u/%u) for " RTE_IPV6_ADDR_FMT
+					": dut=(%d, %u), ref=(%d, %u)\n",
+					phase, op, j, n,
+					RTE_IPV6_ADDR_SPLIT(&ips[j]),
+					r_c, nh_c, r_ref, nh_ref);
+			return -1;
+		}
+
+#ifdef RTE_LPM6C_X86_64_ASM
+		nh_asm = 0;
+		r_asm = __rte_lpm6c_lookup_asm(dut, &ips[j], &nh_asm);
+		if (r_asm != r_ref || (r_ref == 0 && nh_asm != nh_ref)) {
+			printf("__rte_lpm6c_lookup_asm mismatch (%s, op=%"
+					PRIu64 ", lane=%u/%u) for "
+					RTE_IPV6_ADDR_FMT
+					": dut=(%d, %u), ref=(%d, %u)\n",
+					phase, op, j, n,
+					RTE_IPV6_ADDR_SPLIT(&ips[j]),
+					r_asm, nh_asm, r_ref, nh_ref);
+			return -1;
+		}
+#endif
+	}
+
+	for (j = 0; j <= n; j++)
+		bulk_c[j] = INT32_MIN;
+
+	ret = __rte_lpm6c_lookup_bulk(dut, ips, bulk_c, n);
+	if (ret != 0 || bulk_c[n] != INT32_MIN) {
+		printf("__rte_lpm6c_lookup_bulk failed (%s, op=%" PRIu64
+				", n=%u): ret=%d, sentinel=0x%x\n",
+				phase, op, n, ret, (unsigned int)bulk_c[n]);
+		return -1;
+	}
+	for (j = 0; j < n; j++) {
+		if (bulk_c[j] != exp_bulk[j]) {
+			printf("__rte_lpm6c_lookup_bulk mismatch (%s, op=%"
+					PRIu64 ", lane=%u/%u) for "
+					RTE_IPV6_ADDR_FMT
+					": dut=%d, ref=%d\n",
+					phase, op, j, n,
+					RTE_IPV6_ADDR_SPLIT(&ips[j]),
+					bulk_c[j], exp_bulk[j]);
+			return -1;
+		}
+	}
+
+#ifdef RTE_LPM6C_X86_64_ASM
+	for (j = 0; j <= n; j++)
+		bulk_asm[j] = INT32_MIN;
+
+	ret = __rte_lpm6c_lookup_bulk_asm(dut, ips, bulk_asm, n);
+	if (ret != 0 || bulk_asm[n] != INT32_MIN) {
+		printf("__rte_lpm6c_lookup_bulk_asm failed (%s, op=%" PRIu64
+				", n=%u): ret=%d, sentinel=0x%x\n",
+				phase, op, n, ret, (unsigned int)bulk_asm[n]);
+		return -1;
+	}
+	for (j = 0; j < n; j++) {
+		if (bulk_asm[j] != exp_bulk[j]) {
+			printf("__rte_lpm6c_lookup_bulk_asm mismatch (%s, op=%"
+					PRIu64 ", lane=%u/%u) for "
+					RTE_IPV6_ADDR_FMT
+					": dut=%d, ref=%d\n",
+					phase, op, j, n,
+					RTE_IPV6_ADDR_SPLIT(&ips[j]),
+					bulk_asm[j], exp_bulk[j]);
+			return -1;
+		}
+	}
+#endif
+
+	return 0;
+}
+
+static int
+verify_all_stored(const struct prefix_pool *pool, const struct rte_lpm6c *dut,
+		const struct rte_lpm6 *ref, uint64_t op, uint32_t *rng)
+{
+	struct rte_ipv6_addr ips[STRESS_BULK_MAX];
+	uint32_t j;
+	unsigned int n;
+	unsigned int lane;
+	int ret;
+
+	j = 0;
+	while (j < pool->len) {
+		n = random_bulk_size(rng, pool->len - j);
+		for (lane = 0; lane < n; lane++)
+			ips[lane] = pool->entries[j + lane].ip;
+
+		ret = verify_lookup_batch(dut, ref, ips, n, op, "stored-all");
+		if (ret != 0)
+			return ret;
+
+		j += n;
+	}
+
+	return 0;
+}
+
+static int
+lpm6c_random_test(struct rte_lpm6c *dut, struct rte_lpm6 *ref, uint64_t ops)
+{
+	struct prefix_pool pool;
+	struct stress_prefix *p;
+	struct rte_ipv6_addr ips[STRESS_BULK_MAX];
+	uint32_t rng;
+	uint32_t idx;
+	uint32_t done;
+	uint32_t tbl8_used;
+	unsigned int n;
+	unsigned int lane;
+	uint64_t i;
+	int ret_dut;
+	int ret_ref;
+	int ret;
+
+	rng = STRESS_RNG_SEED;
+	ret = prefix_pool_init(&pool, STRESS_PREF_CAP);
+	if (ret != 0) {
+		printf("Failed to allocate prefix pool: %d\n", ret);
+		return TEST_FAILED;
+	}
+
+	/* Generate initial prefixes */
+	for (i = 0; i < STRESS_PREF_CAP; i++) {
+		p = prefix_pool_add(&pool);
+		if (p == NULL)
+			break;
+
+		random_prefix16_42(&p->ip, &p->depth, &rng);
+		p->nh = xorshift32(&rng) & 0xFFFF;
+
+		ret_dut = rte_lpm6c_add(dut, &p->ip, p->depth, p->nh);
+		ret_ref = rte_lpm6_add(ref, &p->ip, p->depth, p->nh);
+		if (ret_dut != 0 || ret_ref != 0) {
+			printf("Initial add failed at %" PRIu64 " for "
+					RTE_IPV6_ADDR_FMT
+					"/%u: dut=%d, ref=%d\n",
+					i, RTE_IPV6_ADDR_SPLIT(&p->ip),
+					p->depth, ret_dut, ret_ref);
+			goto fail;
+		}
+	}
+
+	if (verify_all_stored(&pool, dut, ref, 0, &rng) != 0)
+		goto fail;
+
+	for (i = 0; i < ops; i++) {
+		/* Maybe delete one */
+		if ((xorshift32(&rng) & 1) && pool.len > 0) {
+			if (prefix_pool_delete_random(&pool, dut, ref,
+					&rng) != 0)
+				goto fail;
+		}
+
+		/* Maybe add one */
+		if (xorshift32(&rng) & 1) {
+			p = prefix_pool_add(&pool);
+			if (p != NULL) {
+				random_prefix16_42(&p->ip, &p->depth, &rng);
+				p->nh = xorshift32(&rng) & 0xFFFF;
+
+				ret_dut = rte_lpm6c_add(dut, &p->ip, p->depth,
+						p->nh);
+				ret_ref = rte_lpm6_add(ref, &p->ip, p->depth,
+						p->nh);
+				if (ret_dut != 0 || ret_ref != 0) {
+					printf("Add failed at op %" PRIu64
+							" for "
+							RTE_IPV6_ADDR_FMT
+							"/%u: dut=%d, ref=%d\n",
+							i,
+							RTE_IPV6_ADDR_SPLIT(&p->ip),
+							p->depth, ret_dut,
+							ret_ref);
+					goto fail;
+				}
+			}
+		}
+
+		/* Verify stored prefixes: full sweep periodically, sampled every op */
+		if (((i + 1) % STRESS_FULL_VERIFY_INTERVAL) == 0 ||
+				(i + 1) == ops) {
+			if (verify_all_stored(&pool, dut, ref, i, &rng) != 0)
+				goto fail;
+		} else if (pool.len > 0) {
+			done = 0;
+			while (done < STRESS_STORED_LOOKUPS) {
+				n = random_bulk_size(&rng,
+						STRESS_STORED_LOOKUPS - done);
+				for (lane = 0; lane < n; lane++) {
+					idx = xorshift32(&rng) % pool.len;
+					ips[lane] = pool.entries[idx].ip;
+				}
+				if (verify_lookup_batch(dut, ref, ips, n, i,
+						"stored-sample") != 0)
+					goto fail;
+				done += n;
+			}
+		}
+
+		/* Extra random IPv6 probes */
+		done = 0;
+		while (done < STRESS_EXTRA_RANDOM_LOOKUPS) {
+			n = random_bulk_size(&rng,
+					STRESS_EXTRA_RANDOM_LOOKUPS - done);
+			for (lane = 0; lane < n; lane++)
+				random_ipv6(&ips[lane], &rng);
+			if (verify_lookup_batch(dut, ref, ips, n, i,
+					"random") != 0)
+				goto fail;
+			done += n;
+		}
+	}
+
+	/* Drain all remaining prefixes and verify no tbl8 leaks */
+	while (pool.len > 0) {
+		if (prefix_pool_delete_at(&pool, pool.len - 1, dut, ref) != 0)
+			goto fail;
+	}
+
+	tbl8_used = rte_lpm6c_tbl8_in_use(dut);
+	if (tbl8_used != 0) {
+		printf("tbl8 leak after draining all rules: %u still in use\n",
+				tbl8_used);
+		goto fail;
+	}
+
+	prefix_pool_free(&pool);
+	return TEST_SUCCESS;
+
+fail:
+	prefix_pool_free(&pool);
+	return TEST_FAILED;
+}
+
+static int
+test_lpm6c_stress(void)
+{
+	struct rte_lpm6_config ref_config;
+	struct rte_lpm6c_config dut_config;
+	struct rte_lpm6 *ref;
+	struct rte_lpm6c *dut;
+	int ret;
+
+	ref = NULL;
+	dut = NULL;
+
+	ref_config = (struct rte_lpm6_config){
+		.max_rules = STRESS_MAX_RULES,
+		.number_tbl8s = STRESS_NUMBER_TBL8S,
+	};
+
+	dut_config = (struct rte_lpm6c_config){
+		.max_rules = STRESS_MAX_RULES,
+		.number_tbl8s = STRESS_NUMBER_TBL8S,
+	};
+
+	printf("Begin random IPv6 LPM6C stress test\n");
+
+	ref = rte_lpm6_create("lpm6c_stress_ref", SOCKET_ID_ANY, &ref_config);
+	if (ref == NULL) {
+		printf("Failed to create reference rte_lpm6\n");
+		return TEST_FAILED;
+	}
+
+	dut = rte_lpm6c_create("lpm6c_stress_dut", SOCKET_ID_ANY, &dut_config);
+	if (dut == NULL) {
+		printf("Failed to create rte_lpm6c\n");
+		rte_lpm6_free(ref);
+		return TEST_FAILED;
+	}
+
+	ret = lpm6c_random_test(dut, ref, STRESS_OPS);
+
+	rte_lpm6c_free(dut);
+	rte_lpm6_free(ref);
+
+	printf("End random IPv6 LPM6C stress test (%s)\n",
+			ret == TEST_SUCCESS ? "PASS" : "FAIL");
+	return ret;
+}
+
+REGISTER_STRESS_TEST(lpm6c_stress_autotest, test_lpm6c_stress);
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..bd7d5406ee 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,14 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Added path-compressed IPv6 LPM (LPM6C) library API.**
+
+  Added an experimental path-compressed DIR24-8 IPv6 Longest Prefix Match
+  implementation (``rte_lpm6c``) to the LPM library.
+  It reduces tbl8 memory usage and accelerates lookups on sparse deep IPv6
+  prefixes, providing scalar and 4-way bulk lookup routines with x86-64
+  inline assembly paths.
+
 
 Removed Items
 -------------
diff --git a/lib/lpm/meson.build b/lib/lpm/meson.build
index cff8fed473..f117986485 100644
--- a/lib/lpm/meson.build
+++ b/lib/lpm/meson.build
@@ -1,8 +1,8 @@
 # SPDX-License-Identifier: BSD-3-Clause
 # Copyright(c) 2017 Intel Corporation
 
-sources = files('rte_lpm.c', 'rte_lpm6.c')
-headers = files('rte_lpm.h', 'rte_lpm6.h')
+sources = files('rte_lpm.c', 'rte_lpm6.c', 'rte_lpm6c.c')
+headers = files('rte_lpm.h', 'rte_lpm6.h', 'rte_lpm6c.h')
 # since header files have different names, we can install all vector headers
 # without worrying about which architecture we actually need
 indirect_headers += files(
diff --git a/lib/lpm/rte_lpm6c.c b/lib/lpm/rte_lpm6c.c
new file mode 100644
index 0000000000..b85e7669e6
--- /dev/null
+++ b/lib/lpm/rte_lpm6c.c
@@ -0,0 +1,1381 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2016-2026 Alex Kiselev, alex at BisonRouter.com
+ */
+
+#include <string.h>
+#include <stdint.h>
+#include <errno.h>
+#include <stdio.h>
+#include <sys/queue.h>
+
+#include <eal_export.h>
+#include <rte_log.h>
+#include <rte_branch_prediction.h>
+#include <rte_common.h>
+#include <rte_debug.h>
+#include <rte_memory.h>
+#include <rte_malloc.h>
+#include <rte_eal_memconfig.h>
+#include <rte_errno.h>
+#include <rte_hash.h>
+#include <rte_jhash.h>
+#include <rte_tailq.h>
+#include <rte_ip6.h>
+#include "lpm_log.h"
+#include "rte_lpm6c.h"
+
+#define RULE_HASH_TABLE_EXTRA_SPACE              64
+#define TBL24_IND                        UINT32_MAX
+
+#define RTE_LPM6C_ROOT_TBL_IND(ip) ( \
+		((uint32_t)(ip)->a[0] << RTE_LPM6C_BYTES2_SIZE) | \
+		((uint32_t)(ip)->a[1] << RTE_LPM6C_BYTE_SIZE) | (ip)->a[2])
+
+#define lpm6_tbl8_ind next_hop
+
+enum valid_flag {
+	INVALID = 0,
+	VALID
+};
+
+TAILQ_HEAD(rte_lpm6c_list, rte_tailq_entry);
+
+static struct rte_tailq_elem rte_lpm6c_tailq = {
+	.name = "RTE_LPM6C",
+};
+EAL_REGISTER_TAILQ(rte_lpm6c_tailq)
+
+/*
+ * Convert a bit depth (1..8) to a one-byte mask (e.g., 4 -> 0xF0).
+ */
+static uint8_t __rte_pure
+depth_to_mask_1b(uint8_t depth)
+{
+	/*
+	 * Start with the MSB set and arithmetic right-shift to fill the
+	 * leading depth bits with 1s.
+	 */
+	return (signed char)0x80 >> (depth - 1);
+}
+
+/*
+ * Hash function for the rte_hash table storing LPM6C rules.
+ */
+static inline uint32_t
+rule_hash(const void *data, __rte_unused uint32_t data_len,
+		  uint32_t init_val)
+{
+	return rte_jhash(data, sizeof(struct rte_lpm6c_rule_key), init_val);
+}
+
+/*
+ * Initialize the pool of free tbl8 indexes.
+ */
+static void
+tbl8_pool_init(struct rte_lpm6c *lpm)
+{
+	uint32_t i;
+
+	/* Populate the pool with all tbl8 indexes. */
+	for (i = 0; i < lpm->number_tbl8s; i++)
+		lpm->tbl8_pool[i] = i;
+
+	lpm->tbl8_pool_pos = 0;
+}
+
+/*
+ * Allocate a free tbl8 index from the pool.
+ */
+static inline int
+tbl8_get(struct rte_lpm6c *lpm, uint32_t *tbl8_ind)
+{
+	if (lpm->tbl8_pool_pos == lpm->number_tbl8s)
+		/* No free tbl8 available. */
+		return -ENOSPC;
+
+	/* Pop the next free index. */
+	*tbl8_ind = lpm->tbl8_pool[lpm->tbl8_pool_pos++];
+	return 0;
+}
+
+/*
+ * Return a tbl8 index to the free pool.
+ */
+static inline int
+tbl8_put(struct rte_lpm6c *lpm, uint32_t tbl8_ind)
+{
+	if (lpm->tbl8_pool_pos == 0)
+		/* Pool is already full. */
+		return -ENOSPC;
+
+	lpm->tbl8_pool[--lpm->tbl8_pool_pos] = tbl8_ind;
+	return 0;
+}
+
+/*
+ * Initialize a rule key. The caller must pass an already-masked IP address.
+ */
+static inline void
+rule_key_init(struct rte_lpm6c_rule_key *key, const struct rte_ipv6_addr *ip,
+		  uint8_t depth)
+{
+	key->ip = *ip;
+	key->depth = depth;
+}
+
+/*
+ * Allocate and initialize an LPM6C object.
+ */
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_lpm6c_create, 27.03)
+struct rte_lpm6c *
+rte_lpm6c_create(const char *name, int socket_id,
+		const struct rte_lpm6c_config *config)
+{
+	char mem_name[RTE_LPM6C_NAMESIZE + 4];
+	char hash_name[RTE_HASH_NAMESIZE];
+	struct rte_lpm6c *lpm;
+	struct rte_lpm6c *existing;
+	struct rte_tailq_entry *te;
+	struct rte_tailq_entry *cur;
+	uint64_t mem_size, hash_entries;
+	size_t name_len;
+	struct rte_lpm6c_list *lpm_list;
+	struct rte_hash *rules_tbl;
+	uint32_t *tbl8_pool;
+	struct rte_lpm6c_tbl8_hdr *tbl8_hdrs;
+	int ret;
+
+	lpm = NULL;
+	te = NULL;
+	rules_tbl = NULL;
+	tbl8_pool = NULL;
+	tbl8_hdrs = NULL;
+	lpm_list = RTE_TAILQ_CAST(rte_lpm6c_tailq.head, rte_lpm6c_list);
+
+	static_assert(sizeof(struct rte_lpm6c_tbl_entry) == sizeof(uint32_t),
+			"rte_lpm6c_tbl_entry must be 32 bits");
+
+	/* Check user arguments. */
+	if (name == NULL || (socket_id != SOCKET_ID_ANY && socket_id < 0) ||
+			config == NULL || config->max_rules == 0 ||
+			config->number_tbl8s == 0 ||
+			config->number_tbl8s > RTE_LPM6C_TBL8_MAX_NUM_GROUPS) {
+		rte_errno = EINVAL;
+		return NULL;
+	}
+
+	name_len = strnlen(name, RTE_LPM6C_NAMESIZE);
+	if (name_len >= RTE_LPM6C_NAMESIZE) {
+		rte_errno = EINVAL;
+		return NULL;
+	}
+
+	/* Compute hash table size in 64-bit integer math and bound check. */
+	hash_entries = (uint64_t)config->max_rules +
+			(uint64_t)config->max_rules / 5 +
+			RULE_HASH_TABLE_EXTRA_SPACE;
+	if (hash_entries > RTE_HASH_ENTRIES_MAX) {
+		rte_errno = EINVAL;
+		return NULL;
+	}
+
+	/* Fast duplicate-name check before performing heavy allocations. */
+	rte_mcfg_tailq_read_lock();
+	TAILQ_FOREACH(cur, lpm_list, next) {
+		existing = (struct rte_lpm6c *)cur->data;
+		if (strncmp(name, existing->name, RTE_LPM6C_NAMESIZE) == 0)
+			break;
+	}
+	rte_mcfg_tailq_read_unlock();
+	if (cur != NULL) {
+		rte_errno = EEXIST;
+		return NULL;
+	}
+
+	/* Allocate memory to store the LPM data structures. */
+	ret = snprintf(mem_name, sizeof(mem_name), "LPM_%s", name);
+	if (ret < 0 || (size_t)ret >= sizeof(mem_name)) {
+		rte_errno = EINVAL;
+		return NULL;
+	}
+	mem_size = sizeof(*lpm) +
+			((uint64_t)sizeof(lpm->tbl8[0]) * config->number_tbl8s);
+	lpm = rte_zmalloc_socket(mem_name, (size_t)mem_size,
+			RTE_CACHE_LINE_SIZE, socket_id);
+	if (lpm == NULL) {
+		LPM_LOG(ERR, "LPM memory allocation failed");
+		rte_errno = ENOMEM;
+		goto fail;
+	}
+
+	/*
+	 * Create rules hash table using the unique LPM pointer in its name so
+	 * long LPM names (up to RTE_LPM6C_NAMESIZE - 1) never truncate or
+	 * collide with other tables.
+	 */
+	ret = snprintf(hash_name, sizeof(hash_name), "LPM6C_H_%p", lpm);
+	if (ret < 0 || (size_t)ret >= sizeof(hash_name)) {
+		rte_errno = EINVAL;
+		goto fail;
+	}
+	struct rte_hash_parameters rule_hash_tbl_params = {
+		.entries = (uint32_t)hash_entries,
+		.key_len = sizeof(struct rte_lpm6c_rule_key),
+		.hash_func = rule_hash,
+		.hash_func_init_val = 0,
+		.name = hash_name,
+		.reserved = 0,
+		.socket_id = socket_id,
+		.extra_flag = 0
+	};
+
+	rules_tbl = rte_hash_create(&rule_hash_tbl_params);
+	if (rules_tbl == NULL) {
+		LPM_LOG(ERR, "LPM rules hash table allocation failed: %s (%d)",
+				rte_strerror(rte_errno), rte_errno);
+		goto fail;
+	}
+
+	/* Allocate tbl8 index pool. */
+	tbl8_pool = rte_malloc_socket(NULL,
+			sizeof(uint32_t) * config->number_tbl8s,
+			RTE_CACHE_LINE_SIZE, socket_id);
+	if (tbl8_pool == NULL) {
+		rte_errno = ENOMEM;
+		LPM_LOG(ERR, "LPM tbl8 pool allocation failed: %s (%d)",
+				rte_strerror(rte_errno), rte_errno);
+		goto fail;
+	}
+
+	/* Allocate tbl8 headers. */
+	tbl8_hdrs = rte_malloc_socket(NULL,
+			sizeof(struct rte_lpm6c_tbl8_hdr) * config->number_tbl8s,
+			RTE_CACHE_LINE_SIZE, socket_id);
+	if (tbl8_hdrs == NULL) {
+		rte_errno = ENOMEM;
+		LPM_LOG(ERR, "LPM tbl8 headers allocation failed: %s (%d)",
+				rte_strerror(rte_errno), rte_errno);
+		goto fail;
+	}
+
+	/* Allocate tailq entry. */
+	te = rte_zmalloc("LPM6C_TAILQ_ENTRY", sizeof(*te), 0);
+	if (te == NULL) {
+		LPM_LOG(ERR, "Failed to allocate tailq entry!");
+		rte_errno = ENOMEM;
+		goto fail;
+	}
+
+	/* Save user arguments. */
+	lpm->max_rules = config->max_rules;
+	lpm->number_tbl8s = config->number_tbl8s;
+	memcpy(lpm->name, name, name_len + 1);
+	lpm->rules_tbl = rules_tbl;
+	lpm->tbl8_pool = tbl8_pool;
+	lpm->tbl8_hdrs = tbl8_hdrs;
+
+	/* Initialize the free tbl8 index pool. */
+	tbl8_pool_init(lpm);
+
+	te->data = (void *)lpm;
+
+	/* Re-verify uniqueness under the write lock before inserting. */
+	rte_mcfg_tailq_write_lock();
+	TAILQ_FOREACH(cur, lpm_list, next) {
+		existing = (struct rte_lpm6c *)cur->data;
+		if (strncmp(name, existing->name, RTE_LPM6C_NAMESIZE) == 0)
+			break;
+	}
+	if (cur != NULL) {
+		rte_mcfg_tailq_write_unlock();
+		rte_errno = EEXIST;
+		goto fail;
+	}
+	TAILQ_INSERT_TAIL(lpm_list, te, next);
+	rte_mcfg_tailq_write_unlock();
+
+	return lpm;
+
+fail:
+	rte_free(te);
+	rte_free(tbl8_hdrs);
+	rte_free(tbl8_pool);
+	rte_hash_free(rules_tbl);
+	rte_free(lpm);
+
+	return NULL;
+}
+
+/*
+ * Find an existing LPM6C table by name and return a pointer to it.
+ */
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_lpm6c_find_existing, 27.03)
+struct rte_lpm6c *
+rte_lpm6c_find_existing(const char *name)
+{
+	struct rte_lpm6c *l = NULL;
+	struct rte_tailq_entry *te;
+	struct rte_lpm6c_list *lpm_list;
+
+	lpm_list = RTE_TAILQ_CAST(rte_lpm6c_tailq.head, rte_lpm6c_list);
+
+	rte_mcfg_tailq_read_lock();
+	TAILQ_FOREACH(te, lpm_list, next) {
+		l = (struct rte_lpm6c *)te->data;
+		if (strncmp(name, l->name, RTE_LPM6C_NAMESIZE) == 0)
+			break;
+	}
+	rte_mcfg_tailq_read_unlock();
+
+	if (te == NULL) {
+		rte_errno = ENOENT;
+		return NULL;
+	}
+
+	return l;
+}
+
+/*
+ * Free memory allocated for an LPM6C table.
+ */
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_lpm6c_free, 27.03)
+void
+rte_lpm6c_free(struct rte_lpm6c *lpm)
+{
+	struct rte_lpm6c_list *lpm_list;
+	struct rte_tailq_entry *te;
+
+	/* Check user arguments. */
+	if (lpm == NULL)
+		return;
+
+	lpm_list = RTE_TAILQ_CAST(rte_lpm6c_tailq.head, rte_lpm6c_list);
+
+	rte_mcfg_tailq_write_lock();
+
+	/* Find our tailq entry. */
+	TAILQ_FOREACH(te, lpm_list, next) {
+		if (te->data == (void *)lpm)
+			break;
+	}
+
+	if (te != NULL)
+		TAILQ_REMOVE(lpm_list, te, next);
+
+	rte_mcfg_tailq_write_unlock();
+
+	rte_free(lpm->tbl8_hdrs);
+	rte_free(lpm->tbl8_pool);
+	rte_hash_free(lpm->rules_tbl);
+	rte_free(lpm);
+	rte_free(te);
+}
+
+/* Look up a rule by pre-initialized key. */
+static inline bool
+rule_find_with_key(const struct rte_lpm6c *lpm,
+		  const struct rte_lpm6c_rule_key *rule_key,
+		  uint32_t *next_hop)
+{
+	void *data;
+	int ret;
+
+	/* Look up the rule in the hash table. */
+	ret = rte_hash_lookup_data(lpm->rules_tbl, rule_key, &data);
+	if (ret >= 0) {
+		*next_hop = (uint32_t)(uintptr_t)data;
+		return true;
+	}
+
+	return false;
+}
+
+/* Look up a rule by masked IP and depth. */
+static bool
+rule_find(const struct rte_lpm6c *lpm, const struct rte_ipv6_addr *ip,
+		uint8_t depth, uint32_t *next_hop)
+{
+	struct rte_lpm6c_rule_key rule_key;
+
+	/* Initialize rule key. */
+	rule_key_init(&rule_key, ip, depth);
+
+	return rule_find_with_key(lpm, &rule_key, next_hop);
+}
+
+/*
+ * Check if a rule already exists in the rules table and update its next hop
+ * if so; otherwise add a new rule if space is available.
+ *
+ * Returns:
+ *    0 - next hop of existing rule was updated
+ *    1 - new rule successfully added
+ *   <0 - error
+ */
+static inline int
+rule_add(struct rte_lpm6c *lpm, struct rte_ipv6_addr *ip, uint8_t depth,
+		  uint32_t next_hop)
+{
+	int ret;
+	bool rule_exist;
+	struct rte_lpm6c_rule_key rule_key;
+	uint32_t unused;
+
+	/* Initialize rule key. */
+	rule_key_init(&rule_key, ip, depth);
+
+	/* Check whether the rule already exists in the hash table. */
+	rule_exist = rule_find_with_key(lpm, &rule_key, &unused);
+
+	/*
+	 * If the rule does not exist, check whether space remains in the
+	 * rules table.
+	 */
+	if (!rule_exist && lpm->used_rules == lpm->max_rules)
+		return -ENOSPC;
+
+	/* Add the rule or update its next hop. */
+	ret = rte_hash_add_key_data(lpm->rules_tbl, &rule_key,
+		(void *)(uintptr_t)next_hop);
+	if (ret < 0)
+		return ret;
+
+	/* Increment the used rules counter for new rules. */
+	if (!rule_exist) {
+		lpm->used_rules++;
+		return 1;
+	}
+
+	return 0;
+}
+
+/*
+ * Find the most specific existing rule covering (ip, depth) with a smaller
+ * depth.
+ */
+static bool
+rule_find_less_specific(struct rte_lpm6c *lpm, const struct rte_ipv6_addr *ip,
+		  uint8_t depth, struct rte_lpm6c_rule *rule)
+{
+	uint32_t next_hop;
+	uint8_t mask;
+	struct rte_lpm6c_rule_key rule_key;
+
+	if (depth == 1)
+		return false;
+
+	rule_key_init(&rule_key, ip, depth);
+
+	while (depth > 1) {
+		depth--;
+
+		/* Clear one more bit of the key on each iteration. */
+		mask = depth & 7; /* depth % RTE_LPM6C_BYTE_SIZE */
+		if (mask > 0)
+			mask = depth_to_mask_1b(mask);
+
+		rule_key.depth = depth;
+		rule_key.ip.a[depth >> 3] &= mask;
+
+		if (rule_find_with_key(lpm, &rule_key, &next_hop)) {
+			rule->depth = depth;
+			rule->ip = rule_key.ip;
+			rule->next_hop = next_hop;
+			return true;
+		}
+	}
+
+	return false;
+}
+
+/*
+ * Recursively propagate a rule (or its deletion when valid == INVALID) into
+ * a child tbl8 subtree, updating lsp_next_hop and any leaf entries that are
+ * invalid or have depth <= old_depth.
+ */
+static void
+expand_rule(struct rte_lpm6c *lpm, uint32_t tbl8_ind, uint8_t old_depth,
+		uint8_t new_depth, uint32_t next_hop, uint8_t valid)
+{
+	uint32_t j;
+	struct rte_lpm6c_tbl8_hdr *tbl_hdr;
+	struct rte_lpm6c_tbl8 *tbl;
+	struct rte_lpm6c_tbl_entry *entries;
+
+	tbl_hdr = &lpm->tbl8_hdrs[tbl8_ind];
+	tbl = &lpm->tbl8[tbl8_ind];
+
+	if (tbl_hdr->lsp_depth <= old_depth ||
+			tbl->lsp_next_hop == RTE_LPM6C_UNDEF_NEXT_HOP) {
+		if (valid) {
+			tbl->lsp_next_hop = next_hop;
+			tbl_hdr->lsp_depth = new_depth;
+		} else {
+			tbl->lsp_next_hop = RTE_LPM6C_UNDEF_NEXT_HOP;
+			tbl_hdr->lsp_depth = 0;
+		}
+	}
+
+	entries = lpm->tbl8[tbl8_ind].entries;
+
+	struct rte_lpm6c_tbl_entry new_tbl8_entry = {
+		.valid = valid,
+		.valid_group = valid,
+		.depth = new_depth,
+		.next_hop = next_hop,
+		.ext_entry = 0,
+	};
+
+	for (j = 0; j < RTE_LPM6C_TBL8_GROUP_NUM_ENTRIES; j++)
+		if (!entries[j].valid || (entries[j].ext_entry == 0
+				&& entries[j].depth <= old_depth)) {
+
+			entries[j] = new_tbl8_entry;
+
+		} else if (entries[j].ext_entry == 1) {
+
+			expand_rule(lpm, entries[j].lpm6_tbl8_ind,
+					  old_depth, new_depth, next_hop, valid);
+		}
+}
+
+/*
+ * Initialize a tbl8 header along with its masked prefix and fallback metadata.
+ */
+static inline void
+init_tbl8_header(struct rte_lpm6c *lpm, const struct rte_ipv6_addr *ip,
+		  uint8_t depth, uint32_t tbl_ind, uint32_t owner_tbl_ind,
+		  uint32_t owner_entry_ind, uint32_t lsp_next_hop, uint8_t lsp_depth)
+{
+	struct rte_lpm6c_tbl8_hdr *tbl_hdr = &lpm->tbl8_hdrs[tbl_ind];
+	struct rte_lpm6c_tbl8 *tbl = &lpm->tbl8[tbl_ind];
+
+	tbl_hdr->owner_tbl_ind = owner_tbl_ind;
+	tbl_hdr->owner_entry_ind = owner_entry_ind;
+
+	tbl_hdr->nb_ext  = 0;
+	tbl_hdr->nb_rule  = 0;
+
+	tbl->ip = *ip;
+	rte_ipv6_addr_mask(&tbl->ip, depth);
+	tbl_hdr->depth = depth;
+
+	tbl_hdr->lsp_depth = lsp_depth;
+	tbl->lsp_next_hop = lsp_next_hop;
+}
+
+/*
+ * Calculate the table index from 'bytes' IPv6 bytes starting at 1-based
+ * 'first_byte'.
+ */
+static uint32_t
+get_bitshift(const struct rte_ipv6_addr *ip, uint8_t first_byte, uint8_t bytes)
+{
+	uint32_t entry_ind, i;
+	int8_t bitshift;
+
+	entry_ind = 0;
+	for (i = first_byte; i < (uint32_t)(first_byte + bytes); i++) {
+		bitshift = (int8_t)((bytes - i) * RTE_LPM6C_BYTE_SIZE);
+
+		if (bitshift < 0)
+			bitshift = 0;
+		entry_ind = entry_ind | ip->a[i - 1] << bitshift;
+	}
+
+	return entry_ind;
+}
+
+/*
+ * Return the number of free tbl8 tables.
+ */
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_lpm6c_tbl8_available, 27.03)
+uint32_t
+rte_lpm6c_tbl8_available(const struct rte_lpm6c *lpm)
+{
+	return lpm->number_tbl8s - lpm->tbl8_pool_pos;
+}
+
+/*
+ * Return the number of tbl8 tables currently in use.
+ */
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_lpm6c_tbl8_in_use, 27.03)
+uint32_t
+rte_lpm6c_tbl8_in_use(const struct rte_lpm6c *lpm)
+{
+	return lpm->tbl8_pool_pos;
+}
+
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_lpm6c_is_rule_present, 27.03)
+int
+rte_lpm6c_is_rule_present(const struct rte_lpm6c *lpm,
+		const struct rte_ipv6_addr *ip, uint8_t depth,
+		uint32_t *next_hop)
+{
+	struct rte_ipv6_addr masked_ip;
+
+	/* Check user arguments. */
+	if (lpm == NULL || next_hop == NULL || ip == NULL ||
+			depth < 1 || depth > RTE_IPV6_MAX_DEPTH)
+		return -EINVAL;
+
+	/* Copy the IP and mask it to avoid modifying user's input data. */
+	masked_ip = *ip;
+	rte_ipv6_addr_mask(&masked_ip, depth);
+
+	return rule_find(lpm, &masked_ip, depth, next_hop) ? 1 : 0;
+}
+
+static uint8_t
+depth_to_level(uint8_t depth)
+{
+	if (depth <= RTE_LPM6C_ROOT_LEV_BYTES * RTE_LPM6C_BYTE_SIZE)
+		return 0;
+	return 1 + (depth - 1 - RTE_LPM6C_ROOT_LEV_BYTES * RTE_LPM6C_BYTE_SIZE) /
+			  RTE_LPM6C_BYTE_SIZE;
+}
+
+static uint8_t
+level_to_depth(uint8_t level)
+{
+	if (level == 0)
+		return 0;
+	return (RTE_LPM6C_ROOT_LEV_BYTES + level - 1) * RTE_LPM6C_BYTE_SIZE;
+}
+
+#define LPM6_TBL_NOT_FOUND 0
+#define LPM6_DEST_TBL_FOUND 1
+#define LPM6_INTRM_TBL_FOUND 2
+
+static int
+find_table(struct rte_lpm6c *lpm, const struct rte_ipv6_addr *ip, uint8_t depth,
+		  uint8_t *p_level, struct rte_lpm6c_tbl_entry **p_tbl,
+		  uint32_t *p_tbl_ind, uint32_t *p_entry_ind)
+{
+	uint8_t bits, first_byte, bytes, level;
+	struct rte_ipv6_addr masked_ip;
+	uint32_t entry_ind, tbl_ind, ext_tbl_ind;
+	int ret;
+	struct rte_lpm6c_tbl_entry *entries;
+	struct rte_lpm6c_tbl8_hdr *tbl_hdr;
+	struct rte_lpm6c_tbl8 *tbl8;
+
+	entries = *p_tbl;
+	tbl_ind = *p_tbl_ind;
+	level = *p_level;
+
+	while (1) {
+		if (level == 0) {
+			first_byte = 1;
+			bytes = RTE_LPM6C_ROOT_LEV_BYTES;
+		} else {
+			first_byte = RTE_LPM6C_ROOT_LEV_BYTES + level;
+			bytes = 1;
+		}
+
+		/*
+		 * Calculate the table index from the bytes inspected at this
+		 * step.
+		 */
+		entry_ind = get_bitshift(ip, first_byte, bytes);
+		/* Number of prefix bits covered through this step. */
+		bits = (uint8_t)((bytes + first_byte - 1) * RTE_LPM6C_BYTE_SIZE);
+
+		/*
+		 * If depth fits within the bits covered so far, this is the
+		 * destination (final) table.
+		 */
+		if (depth <= bits) {
+			ret = LPM6_DEST_TBL_FOUND;
+			break;
+		}
+		if (!entries[entry_ind].valid || entries[entry_ind].ext_entry == 0) {
+			ret = LPM6_INTRM_TBL_FOUND;
+			break;
+		}
+
+		/* Follow the external entry to the next level. */
+		RTE_ASSERT(entries[entry_ind].ext_entry == 1);
+		level = entries[entry_ind].depth;
+
+		/* Ensure target level does not overshoot the rule depth. */
+		if (depth < level_to_depth(level) + 1) {
+			ret = LPM6_TBL_NOT_FOUND;
+			break;
+		}
+
+		/* Check that the target tbl8 prefix matches the rule IP. */
+		ext_tbl_ind = entries[entry_ind].lpm6_tbl8_ind;
+		tbl_hdr = &lpm->tbl8_hdrs[ext_tbl_ind];
+		tbl8 = &lpm->tbl8[ext_tbl_ind];
+		masked_ip = *ip;
+		rte_ipv6_addr_mask(&masked_ip, tbl_hdr->depth);
+		if (!rte_ipv6_addr_eq(&tbl8->ip, &masked_ip)) {
+			ret = LPM6_TBL_NOT_FOUND;
+			break;
+		}
+
+		tbl_ind = ext_tbl_ind;
+		entries = lpm->tbl8[tbl_ind].entries;
+		*p_level = level;
+	}
+
+	*p_tbl = entries;
+	*p_tbl_ind = tbl_ind;
+	*p_entry_ind = entry_ind;
+	return ret;
+}
+
+static void
+fill_dst_tbl(struct rte_lpm6c *lpm, const struct rte_ipv6_addr *ip,
+		  uint8_t depth, struct rte_lpm6c_tbl_entry *tbl, uint8_t level,
+		  uint32_t tbl_ind, int is_new_rule, uint32_t next_hop)
+{
+	uint32_t entry_ind, tbl_range, i;
+	uint8_t bits_covered, first_byte, bytes;
+
+	if (level == 0) {
+		first_byte = 1;
+		bytes = RTE_LPM6C_ROOT_LEV_BYTES;
+	} else {
+		first_byte = RTE_LPM6C_ROOT_LEV_BYTES + level;
+		bytes = 1;
+	}
+
+	/*
+	 * Calculate the starting entry index from the bytes inspected at this
+	 * step.
+	 */
+	entry_ind = get_bitshift(ip, first_byte, bytes);
+	/* Number of prefix bits covered through this step. */
+	bits_covered = (uint8_t)((bytes + first_byte - 1) * RTE_LPM6C_BYTE_SIZE);
+
+	/*
+	 * Expand the rule across all table entries covered by its prefix
+	 * length.
+	 */
+	RTE_ASSERT(depth <= bits_covered);
+	tbl_range = 1 << (bits_covered - depth);
+
+	for (i = entry_ind; i < (entry_ind + tbl_range); i++) {
+		if (!tbl[i].valid || (tbl[i].ext_entry == 0 &&
+				tbl[i].depth <= depth)) {
+
+			struct rte_lpm6c_tbl_entry new_tbl_entry = {
+				.next_hop = next_hop,
+				.depth = depth,
+				.valid = VALID,
+				.valid_group = VALID,
+				.ext_entry = 0,
+			};
+
+			tbl[i] = new_tbl_entry;
+
+		} else if (tbl[i].ext_entry == 1) {
+			/*
+			 * Entry points to a child tbl8; propagate the rule
+			 * into its subtree.
+			 */
+			expand_rule(lpm, tbl[i].lpm6_tbl8_ind, depth, depth,
+					  next_hop, VALID);
+		}
+	}
+
+	/* Increment the rule count for this tbl8. */
+	if (tbl_ind != TBL24_IND && is_new_rule)
+		lpm->tbl8_hdrs[tbl_ind].nb_rule++;
+}
+
+static void
+add_new_tbl(struct rte_lpm6c *lpm, const struct rte_ipv6_addr *ip,
+		struct rte_lpm6c_tbl_entry *parent_tbl, uint32_t entry_ind,
+		uint32_t parent_tbl_ind, uint8_t level,
+		struct rte_lpm6c_tbl_entry **p_new_tbl,
+		uint32_t *p_new_tbl_ind)
+{
+	bool lsp;
+	uint8_t lsp_depth;
+	int ret;
+	uint32_t tbl8_gindex, child_ind;
+	uint32_t lsp_next_hop;
+	struct rte_lpm6c_tbl_entry *new_tbl;
+
+	/* Allocate a new tbl8 index (caller verified pool availability). */
+	tbl8_gindex = 0;
+	ret = tbl8_get(lpm, &tbl8_gindex);
+	RTE_ASSERT(ret == 0);
+	RTE_SET_USED(ret);
+	new_tbl = lpm->tbl8[tbl8_gindex].entries;
+
+	lsp = false;
+	lsp_next_hop = RTE_LPM6C_UNDEF_NEXT_HOP;
+	lsp_depth = 0;
+
+	if (parent_tbl[entry_ind].valid) {
+		if (parent_tbl[entry_ind].ext_entry) {
+			/*
+			 * Inserting an intermediate tbl8 directly above an
+			 * existing child: inherit the child's covering rule
+			 * since no rules exist in the skipped gap.
+			 */
+			child_ind = parent_tbl[entry_ind].lpm6_tbl8_ind;
+			if (lpm->tbl8[child_ind].lsp_next_hop !=
+					RTE_LPM6C_UNDEF_NEXT_HOP) {
+				lsp = true;
+				lsp_next_hop = lpm->tbl8[child_ind].lsp_next_hop;
+				lsp_depth = lpm->tbl8_hdrs[child_ind].lsp_depth;
+			}
+		} else {
+			lsp = true;
+			lsp_next_hop = parent_tbl[entry_ind].next_hop;
+			lsp_depth = parent_tbl[entry_ind].depth;
+		}
+	}
+
+	if (lsp) {
+		/*
+		 * Populate the new tbl8 with the covering less-specific rule
+		 * so unmatched entries fall back to it.
+		 */
+		int i;
+
+		struct rte_lpm6c_tbl_entry tbl_entry = {
+			.next_hop = lsp_next_hop,
+			.depth = lsp_depth,
+			.valid = VALID,
+			.valid_group = VALID,
+			.ext_entry = 0
+		};
+
+		/* Fill all entries of the new tbl8 with the fallback rule. */
+		for (i = 0; i < RTE_LPM6C_TBL8_GROUP_NUM_ENTRIES; i++)
+			new_tbl[i] = tbl_entry;
+	} else
+		/* Invalidate all entries in the new tbl8. */
+		memset(new_tbl, 0,
+				RTE_LPM6C_TBL8_GROUP_NUM_ENTRIES *
+				sizeof(struct rte_lpm6c_tbl_entry));
+
+	/* Initialize the new tbl8 header and link it to its owner table. */
+	init_tbl8_header(lpm, ip, level_to_depth(level),
+			tbl8_gindex, parent_tbl_ind, entry_ind,
+			lsp_next_hop, lsp_depth);
+
+	/* Link the parent entry to the new tbl8. */
+	struct rte_lpm6c_tbl_entry new_tbl_entry = {
+		.lpm6_tbl8_ind = tbl8_gindex,
+		.depth = level,
+		.valid = VALID,
+		.valid_group = VALID,
+		.ext_entry = 1,
+	};
+
+	parent_tbl[entry_ind] = new_tbl_entry;
+
+	/* Increment the external-entry count in the parent tbl8. */
+	if (parent_tbl_ind != TBL24_IND)
+		lpm->tbl8_hdrs[parent_tbl_ind].nb_ext++;
+
+	*p_new_tbl = new_tbl;
+	*p_new_tbl_ind = tbl8_gindex;
+}
+
+static uint8_t
+intermediate_tbl_level(const struct rte_lpm6c *lpm,
+		const struct rte_ipv6_addr *ip, uint8_t depth,
+		const struct rte_lpm6c_tbl_entry *tbl, uint32_t entry_ind)
+{
+	uint32_t ext_tbl_ind;
+	const struct rte_lpm6c_tbl8_hdr *ext_tbl_hdr;
+	const struct rte_lpm6c_tbl8 *tbl8;
+	int i, cnt;
+
+	RTE_ASSERT(tbl[entry_ind].ext_entry == 1);
+	ext_tbl_ind = tbl[entry_ind].lpm6_tbl8_ind;
+	ext_tbl_hdr = &lpm->tbl8_hdrs[ext_tbl_ind];
+	tbl8 = &lpm->tbl8[ext_tbl_ind];
+	/* Existing tbl8 prefix and new rule must match at the root level. */
+	RTE_ASSERT(memcmp(ip->a, tbl8->ip.a, RTE_LPM6C_ROOT_LEV_BYTES) == 0);
+
+	cnt = RTE_MIN(depth_to_level(depth), depth_to_level(ext_tbl_hdr->depth));
+	for (i = 1; i <= cnt; i++)
+		if (ip->a[RTE_LPM6C_ROOT_LEV_BYTES + i - 1] !=
+				tbl8->ip.a[RTE_LPM6C_ROOT_LEV_BYTES + i - 1])
+			break;
+
+	return (uint8_t)(i > cnt ? cnt : i);
+}
+
+static void
+add_intermediate_tbl(struct rte_lpm6c *lpm, const struct rte_ipv6_addr *ip,
+		struct rte_lpm6c_tbl_entry *tbl, uint32_t tbl_ind,
+		uint32_t entry_ind, uint8_t level,
+		struct rte_lpm6c_tbl_entry **p_interm_tbl,
+		uint32_t *p_interm_tbl_ind)
+{
+	struct rte_lpm6c_tbl_entry ext_entry;
+	uint32_t ext_tbl_ind, interm_tbl_ind;
+	struct rte_lpm6c_tbl8_hdr *ext_tbl_hdr;
+	struct rte_lpm6c_tbl8 *tbl8;
+	struct rte_lpm6c_tbl_entry *interm_tbl;
+
+	ext_entry = tbl[entry_ind];
+	RTE_ASSERT(ext_entry.ext_entry == 1);
+	ext_tbl_ind = ext_entry.lpm6_tbl8_ind;
+	ext_tbl_hdr = &lpm->tbl8_hdrs[ext_tbl_ind];
+	tbl8 = &lpm->tbl8[ext_tbl_ind];
+
+	/* Allocate and link the new intermediate table. */
+	add_new_tbl(lpm, ip, tbl, entry_ind, tbl_ind, level,
+			&interm_tbl, &interm_tbl_ind);
+
+	/* Move the existing external entry into the intermediate table. */
+	entry_ind = tbl8->ip.a[RTE_LPM6C_ROOT_LEV_BYTES + level - 1];
+	interm_tbl[entry_ind] = ext_entry;
+	/* Update the existing tbl8 header to reference its new parent. */
+	ext_tbl_hdr->owner_tbl_ind = interm_tbl_ind;
+	ext_tbl_hdr->owner_entry_ind = entry_ind;
+
+	if (tbl_ind != TBL24_IND) {
+		RTE_ASSERT(lpm->tbl8_hdrs[tbl_ind].nb_ext > 0);
+		lpm->tbl8_hdrs[tbl_ind].nb_ext--;
+	}
+	lpm->tbl8_hdrs[interm_tbl_ind].nb_ext++;
+
+	*p_interm_tbl = interm_tbl;
+	*p_interm_tbl_ind = interm_tbl_ind;
+}
+
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_lpm6c_add, 27.03)
+int
+rte_lpm6c_add(struct rte_lpm6c *lpm, const struct rte_ipv6_addr *ip,
+		uint8_t depth, uint32_t next_hop)
+{
+	struct rte_lpm6c_tbl_entry *tbl;
+	int ret, is_new_rule;
+	uint32_t tbl_ind, entry_ind, req_tbl8s;
+	uint8_t level, dst_level, interm_level;
+	struct rte_ipv6_addr masked_ip;
+
+	/* Check user arguments. */
+	if (lpm == NULL || depth < 1 || depth > RTE_IPV6_MAX_DEPTH ||
+			next_hop > RTE_LPM6C_TBL8_BITMASK)
+		return -EINVAL;
+
+	/* Copy the IP and mask it to avoid modifying user's input data. */
+	masked_ip = *ip;
+	rte_ipv6_addr_mask(&masked_ip, depth);
+
+	/* Find insertion point and exact number of tbl8s needed (0, 1, or 2). */
+	level = 0;
+	interm_level = 0;
+	tbl = lpm->tbl24;
+	tbl_ind = TBL24_IND;
+	dst_level = depth_to_level(depth);
+	ret = find_table(lpm, &masked_ip, depth,
+			&level, &tbl, &tbl_ind, &entry_ind);
+
+	if (ret == LPM6_DEST_TBL_FOUND) {
+		RTE_ASSERT(level == dst_level);
+		req_tbl8s = 0;
+	} else if (ret == LPM6_INTRM_TBL_FOUND) {
+		req_tbl8s = 1;
+	} else {
+		interm_level = intermediate_tbl_level(lpm, &masked_ip, depth,
+				tbl, entry_ind);
+		req_tbl8s = (interm_level == dst_level) ? 1 : 2;
+	}
+
+	if (rte_lpm6c_tbl8_available(lpm) < req_tbl8s)
+		return -ENOSPC;
+
+	/* Add the rule to the rule table. */
+	is_new_rule = rule_add(lpm, &masked_ip, depth, next_hop);
+	if (is_new_rule < 0)
+		return is_new_rule;
+
+	/* Allocate any required tbl8s (pool space is already guaranteed). */
+	if (ret == LPM6_TBL_NOT_FOUND) {
+		add_intermediate_tbl(lpm, &masked_ip, tbl, tbl_ind,
+				entry_ind, interm_level, &tbl, &tbl_ind);
+		entry_ind = masked_ip.a[RTE_LPM6C_ROOT_LEV_BYTES +
+				interm_level - 1];
+	}
+	if (req_tbl8s == 2 || ret == LPM6_INTRM_TBL_FOUND)
+		add_new_tbl(lpm, &masked_ip, tbl, entry_ind, tbl_ind,
+				dst_level, &tbl, &tbl_ind);
+
+	/* Fill destination table and expand into child subtrees. */
+	fill_dst_tbl(lpm, &masked_ip, depth, tbl, dst_level, tbl_ind,
+			is_new_rule, next_hop);
+
+	return 0;
+}
+
+/*
+ * Delete a rule from the rules hash table (depth must be in 1..128).
+ *
+ * Returns:
+ *   >= 0 - position of the deleted key on success
+ *     <0 - error
+ */
+static inline int
+rule_delete(struct rte_lpm6c *lpm, struct rte_ipv6_addr *ip, uint8_t depth)
+{
+	int ret;
+	struct rte_lpm6c_rule_key rule_key;
+
+	/* Initialize rule key. */
+	rule_key_init(&rule_key, ip, depth);
+
+	/* Delete the rule from the hash table. */
+	ret = rte_hash_del_key(lpm->rules_tbl, (void *)&rule_key);
+	if (ret >= 0)
+		lpm->used_rules--;
+
+	return ret;
+}
+
+/*
+ * Delete a batch of rules.
+ */
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_lpm6c_delete_bulk_func, 27.03)
+int
+rte_lpm6c_delete_bulk_func(struct rte_lpm6c *lpm,
+		const struct rte_ipv6_addr *ips, const uint8_t *depths,
+		unsigned int n)
+{
+	unsigned int i;
+
+	/* Check input arguments. */
+	if (lpm == NULL || ips == NULL || depths == NULL)
+		return -EINVAL;
+
+	for (i = 0; i < n; i++)
+		rte_lpm6c_delete(lpm, &ips[i], depths[i]);
+
+	return 0;
+}
+
+/*
+ * Delete all rules from the LPM table.
+ */
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_lpm6c_delete_all, 27.03)
+void
+rte_lpm6c_delete_all(struct rte_lpm6c *lpm)
+{
+	/* Zero used rules counter. */
+	lpm->used_rules = 0;
+
+	/* Zero tbl24. */
+	memset(lpm->tbl24, 0, sizeof(lpm->tbl24));
+
+	/* Zero tbl8. */
+	memset(lpm->tbl8, 0, sizeof(lpm->tbl8[0]) * lpm->number_tbl8s);
+
+	/* Reinitialize the pool of free tbl8 indexes. */
+	tbl8_pool_init(lpm);
+
+	/* Delete all rules from the rules table. */
+	rte_hash_reset(lpm->rules_tbl);
+}
+
+/*
+ * Iterate over all rules and invoke the callback for each one.
+ */
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_lpm6c_rules_iterate_cb, 27.03)
+void
+rte_lpm6c_rules_iterate_cb(const struct rte_lpm6c *lpm,
+		rte_lpm6c_iter_cb_t cb, void *cb_param)
+{
+	const void *key;
+	void *data;
+	const struct rte_lpm6c_rule_key *rule_key;
+	uint32_t iter;
+
+	iter = 0;
+	while (rte_hash_iterate(lpm->rules_tbl, &key, &data, &iter) >= 0) {
+		rule_key = key;
+		cb(cb_param, &rule_key->ip, rule_key->depth,
+				(uint32_t)(uintptr_t)data);
+	}
+}
+
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_lpm6c_rules_iterate, 27.03)
+int32_t
+rte_lpm6c_rules_iterate(const struct rte_lpm6c *lpm, uint32_t *iter,
+		  const struct rte_ipv6_addr **ip, uint8_t *depth, uint32_t *next_hop)
+{
+	const void *key;
+	void *data;
+	const struct rte_lpm6c_rule_key *rule_key;
+	int32_t ret;
+
+	ret = rte_hash_iterate(lpm->rules_tbl, &key, &data, iter);
+	if (ret >= 0) {
+		rule_key = key;
+		*ip = &rule_key->ip;
+		*depth = rule_key->depth;
+		*next_hop = (uint32_t)(uintptr_t)data;
+	}
+
+	return ret;
+}
+
+/*
+ * Collapse an intermediate tbl8 that has no rules and a single child table.
+ */
+static void
+del_intermediate_tbl(struct rte_lpm6c *lpm, uint32_t tbl_ind,
+		  struct rte_lpm6c_tbl8_hdr *tbl_hdr)
+{
+	unsigned int i;
+	struct rte_lpm6c_tbl_entry *entry, *owner_entry;
+	struct rte_lpm6c_tbl8_hdr *ext_tbl_hdr;
+
+	RTE_ASSERT(tbl_hdr->nb_ext == 1);
+	entry = lpm->tbl8[tbl_ind].entries;
+	for (i = 0; i < RTE_LPM6C_TBL8_GROUP_NUM_ENTRIES; i++, entry++)
+		if (entry->ext_entry == 1)
+			break;
+	RTE_ASSERT(i < RTE_LPM6C_TBL8_GROUP_NUM_ENTRIES);
+
+	/* Move the single child external entry up into the parent table. */
+	if (tbl_hdr->owner_tbl_ind == TBL24_IND)
+		owner_entry = &lpm->tbl24[tbl_hdr->owner_entry_ind];
+	else
+		owner_entry = &lpm->tbl8[tbl_hdr->owner_tbl_ind].entries[
+			tbl_hdr->owner_entry_ind];
+	*owner_entry = *entry;
+
+	/* Update the child tbl8 header to reference the parent table. */
+	ext_tbl_hdr = &lpm->tbl8_hdrs[entry->lpm6_tbl8_ind];
+	ext_tbl_hdr->owner_tbl_ind = tbl_hdr->owner_tbl_ind;
+	ext_tbl_hdr->owner_entry_ind = tbl_hdr->owner_entry_ind;
+
+	tbl8_put(lpm, tbl_ind);
+}
+
+/*
+ * Remove an empty tbl8 from the LPM tree.
+ */
+static void
+remove_tbl(struct rte_lpm6c *lpm, struct rte_lpm6c_tbl8_hdr *tbl_hdr,
+		  uint32_t tbl_ind, struct rte_lpm6c_rule *lsp_rule)
+{
+	struct rte_lpm6c_tbl_entry *owner_entry;
+
+	if (tbl_hdr->owner_tbl_ind == TBL24_IND) {
+		owner_entry = &lpm->tbl24[tbl_hdr->owner_entry_ind];
+		RTE_ASSERT(owner_entry->ext_entry == 1);
+	} else {
+		uint32_t owner_tbl_ind;
+		struct rte_lpm6c_tbl8_hdr *owner_tbl_hdr;
+
+		owner_tbl_ind = tbl_hdr->owner_tbl_ind;
+		owner_entry = &lpm->tbl8[owner_tbl_ind].entries[
+			tbl_hdr->owner_entry_ind];
+		RTE_ASSERT(owner_entry->ext_entry == 1);
+
+		owner_tbl_hdr = &lpm->tbl8_hdrs[owner_tbl_ind];
+		owner_tbl_hdr->nb_ext--;
+		if (owner_tbl_hdr->nb_ext == 1 && owner_tbl_hdr->nb_rule == 0) {
+			/*
+			 * Clear ext_entry on the entry being removed so
+			 * del_intermediate_tbl() finds the remaining child.
+			 */
+			owner_entry->ext_entry = 0;
+			del_intermediate_tbl(lpm, owner_tbl_ind, owner_tbl_hdr);
+			tbl8_put(lpm, tbl_ind);
+			return;
+		}
+	}
+
+	/* Replace owner entry with less-specific rule or invalidate it. */
+	if (lsp_rule != NULL) {
+		struct rte_lpm6c_tbl_entry new_tbl_entry = {
+			.next_hop = lsp_rule->next_hop,
+			.depth = lsp_rule->depth,
+			.valid = VALID,
+			.valid_group = VALID,
+			.ext_entry = 0
+		};
+
+		*owner_entry = new_tbl_entry;
+	} else {
+		struct rte_lpm6c_tbl_entry new_tbl_entry = {
+			.next_hop = 0,
+			.depth = 0,
+			.valid = INVALID,
+			.valid_group = INVALID,
+			.ext_entry = 0
+		};
+
+		*owner_entry = new_tbl_entry;
+	}
+
+	/* Return the removed tbl8 to the free pool. */
+	tbl8_put(lpm, tbl_ind);
+}
+
+/*
+ * Find the range of table entries covered by a rule.
+ */
+static void
+rule_find_range(struct rte_lpm6c *lpm, const struct rte_ipv6_addr *ip,
+		  uint8_t depth, struct rte_lpm6c_tbl_entry **from,
+		  struct rte_lpm6c_tbl_entry **to,
+		  uint32_t *out_tbl_ind)
+{
+	uint32_t ind = 0;
+	uint32_t first_3bytes = RTE_LPM6C_ROOT_TBL_IND(ip);
+
+	if (depth <= RTE_LPM6C_ROOT_LEVEL_BITS) {
+		/* Rule resides in tbl24. */
+		ind = first_3bytes;
+		*from = &lpm->tbl24[ind];
+		ind += (1 << (24 - depth)) - 1;
+		*to = &lpm->tbl24[ind];
+		*out_tbl_ind = TBL24_IND;
+	} else {
+		int i;
+		uint32_t level = 0;
+		uint32_t tbl_ind = 0;
+		struct rte_lpm6c_tbl_entry *entry;
+		struct rte_lpm6c_tbl_entry *entries = NULL;
+
+		/* Start at the root (tbl24) entry. */
+		entry = &lpm->tbl24[first_3bytes];
+		RTE_ASSERT(entry->ext_entry == 1);
+		/* Walk compressed levels until reaching the rule's table. */
+		do {
+			if (level_to_depth(entry->depth) >= depth)
+				break;
+			level = entry->depth;
+			tbl_ind = entry->lpm6_tbl8_ind;
+			entries = lpm->tbl8[tbl_ind].entries;
+			ind = ip->a[RTE_LPM6C_ROOT_LEV_BYTES + level - 1];
+			entry = &entries[ind];
+		} while (entry->ext_entry == 1);
+
+		/* Compute the entry range in the destination tbl8. */
+		*from = entry;
+		RTE_ASSERT(depth > level_to_depth(level));
+		i = depth - level_to_depth(level);
+		RTE_ASSERT(i <= RTE_LPM6C_BYTE_SIZE);
+		ind += (1 << (RTE_LPM6C_BYTE_SIZE - i)) - 1;
+		RTE_ASSERT(entries != NULL);
+		*to = &entries[ind];
+		*out_tbl_ind = tbl_ind;
+	}
+}
+
+/*
+ * Delete a single rule from the LPM6C table.
+ */
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_lpm6c_delete, 27.03)
+int
+rte_lpm6c_delete(struct rte_lpm6c *lpm, const struct rte_ipv6_addr *ip,
+		  uint8_t depth)
+{
+	struct rte_ipv6_addr masked_ip;
+	struct rte_lpm6c_rule lsp_rule_obj;
+	struct rte_lpm6c_rule *lsp_rule;
+	int ret;
+	uint32_t tbl_ind;
+	struct rte_lpm6c_tbl_entry *from, *to;
+	struct rte_lpm6c_tbl8_hdr *tbl_hdr;
+
+	/* Check input arguments. */
+	if (lpm == NULL || depth < 1 || depth > RTE_IPV6_MAX_DEPTH)
+		return -EINVAL;
+
+	tbl_hdr = NULL;
+
+	/* Copy the IP and mask it to avoid modifying user's input data. */
+	masked_ip = *ip;
+	rte_ipv6_addr_mask(&masked_ip, depth);
+
+	/* Delete the rule from the rule table. */
+	ret = rule_delete(lpm, &masked_ip, depth);
+	if (ret < 0)
+		return -ENOENT;
+
+	/* Locate the table entries covered by the deleted rule. */
+	rule_find_range(lpm, &masked_ip, depth, &from, &to, &tbl_ind);
+
+	/* Find the most specific covering rule with a smaller depth. */
+	lsp_rule = rule_find_less_specific(lpm, &masked_ip, depth,
+			&lsp_rule_obj) ? &lsp_rule_obj : NULL;
+
+	/*
+	 * Decrement the rule count for the tbl8 (tbl24 has no header) and
+	 * remove the table if it is now completely empty.
+	 */
+	if (tbl_ind != TBL24_IND) {
+		tbl_hdr = &lpm->tbl8_hdrs[tbl_ind];
+		tbl_hdr->nb_rule--;
+		if (tbl_hdr->nb_rule == 0 && tbl_hdr->nb_ext == 0) {
+			/* Remove the empty tbl8. */
+			remove_tbl(lpm, tbl_hdr, tbl_ind, lsp_rule);
+			return 0;
+		}
+	}
+
+	/* Update all table entries covered by the deleted rule. */
+	for (; from <= to; from++)
+		if (from->ext_entry == 1) {
+			/*
+			 * External entry pointing to a more specific subtree:
+			 * update entries that belonged to the deleted rule.
+			 */
+			if (lsp_rule != NULL)
+				expand_rule(lpm,
+					from->lpm6_tbl8_ind,
+					depth, lsp_rule->depth,
+					lsp_rule->next_hop, VALID);
+			else
+				/*
+				 * No less-specific covering rule exists;
+				 * invalidate inherited entries in the subtree.
+				 */
+				expand_rule(lpm,
+					from->lpm6_tbl8_ind,
+					depth, 0, 0, INVALID);
+		} else if (from->depth == depth) {
+			/* Leaf entry belonging to the deleted rule. */
+			if (lsp_rule != NULL) {
+				struct rte_lpm6c_tbl_entry new_tbl_entry = {
+					.next_hop = lsp_rule->next_hop,
+					.depth = lsp_rule->depth,
+					.valid = VALID,
+					.valid_group = VALID,
+					.ext_entry = 0
+				};
+
+				*from = new_tbl_entry;
+			} else {
+				struct rte_lpm6c_tbl_entry new_tbl_entry = {
+					.next_hop = 0,
+					.depth = 0,
+					.valid = INVALID,
+					.valid_group = INVALID,
+					.ext_entry = 0
+				};
+
+				*from = new_tbl_entry;
+			}
+		}
+
+	if (tbl_ind != TBL24_IND && tbl_hdr->nb_rule == 0 && tbl_hdr->nb_ext == 1)
+		del_intermediate_tbl(lpm, tbl_ind, tbl_hdr);
+
+	return 0;
+}
+
+RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_lpm6c_used_rules, 27.03)
+uint32_t
+rte_lpm6c_used_rules(const struct rte_lpm6c *lpm)
+{
+	return lpm->used_rules;
+}
diff --git a/lib/lpm/rte_lpm6c.h b/lib/lpm/rte_lpm6c.h
new file mode 100644
index 0000000000..b4413c14b8
--- /dev/null
+++ b/lib/lpm/rte_lpm6c.h
@@ -0,0 +1,1694 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2016-2026 Alex Kiselev, alex at BisonRouter.com
+ */
+
+#ifndef _RTE_LPM6C_H_
+#define _RTE_LPM6C_H_
+
+/**
+ * @file
+ * RTE Longest Prefix Match for IPv6 with path compression (LPM6C).
+ *
+ * Implements a path-compressed DIR24-8(n) trie for IPv6 route lookup.
+ */
+
+#include <errno.h>
+#include <stdalign.h>
+#include <stdbool.h>
+#include <stddef.h>
+#include <stdint.h>
+#include <string.h>
+
+#include <rte_compat.h>
+#include <rte_common.h>
+#include <rte_byteorder.h>
+#include <rte_branch_prediction.h>
+#include <rte_memory.h>
+#include <rte_vect.h>
+#include <rte_ip6.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+/** Max number of characters in LPM name. */
+#define RTE_LPM6C_NAMESIZE                 32
+
+#define RTE_LPM6C_ROOT_LEVEL_BITS                24
+#define RTE_LPM6C_TBL24_NUM_ENTRIES        (1 << RTE_LPM6C_ROOT_LEVEL_BITS)
+#define RTE_LPM6C_TBL8_GROUP_NUM_ENTRIES         256
+#define RTE_LPM6C_TBL8_MAX_NUM_GROUPS      (1 << 21)
+
+#define RTE_LPM6C_VALID_EXT_ENTRY_BITMASK 0xA0000000
+#define RTE_LPM6C_LOOKUP_SUCCESS          0x20000000
+#define RTE_LPM6C_TBL8_BITMASK            0x001FFFFF
+
+#define RTE_LPM6C_DEPTH(x)      (((x) >> 21) & 0xFF)
+
+#define RTE_LPM6C_ROOT_LEV_BYTES                  3
+#define RTE_LPM6C_BYTE_SIZE                       8
+#define RTE_LPM6C_BYTES2_SIZE                    16
+
+#define RTE_LPM6C_UNDEF_NEXT_HOP         UINT32_MAX
+
+/** Table entry structure shared by tbl24 and tbl8. */
+struct rte_lpm6c_tbl_entry {
+#if RTE_BYTE_ORDER == RTE_LITTLE_ENDIAN
+	/** Next hop, or tbl8 index if ext_entry is set. */
+	uint32_t next_hop:	21;
+	/** Rule depth, or target tbl8 level if ext_entry is set. */
+	uint32_t depth	:8;
+	/* Flags. */
+	uint32_t valid     :1;   /**< Entry validity flag. */
+	uint32_t valid_group :1; /**< Group validity flag. */
+	uint32_t ext_entry :1;   /**< Set if entry points to a tbl8. */
+#else
+	/* Flags. */
+	uint32_t ext_entry :1;   /**< Set if entry points to a tbl8. */
+	uint32_t valid_group :1; /**< Group validity flag. */
+	uint32_t valid     :1;   /**< Entry validity flag. */
+	/** Rule depth, or target tbl8 level if ext_entry is set. */
+	uint32_t depth	:8;
+	/** Next hop, or tbl8 index if ext_entry is set. */
+	uint32_t next_hop:	21;
+#endif
+};
+
+/* Unpadded size and cache-line padding for struct rte_lpm6c_tbl8. */
+#define RTE_LPM6C_TBL8_UNPADDED_SIZE \
+	(RTE_IPV6_ADDR_SIZE + \
+	sizeof(uint32_t) + \
+	sizeof(struct rte_lpm6c_tbl_entry[RTE_LPM6C_TBL8_GROUP_NUM_ENTRIES]))
+
+#define RTE_LPM6C_TBL8_PADDING ((RTE_CACHE_LINE_SIZE - \
+	(RTE_LPM6C_TBL8_UNPADDED_SIZE % RTE_CACHE_LINE_SIZE)) % \
+	RTE_CACHE_LINE_SIZE)
+
+/** Single tbl8 node in the path-compressed trie. */
+struct __rte_cache_aligned rte_lpm6c_tbl8 {
+	/** Masked IPv6 prefix covered by this tbl8. */
+	struct rte_ipv6_addr ip;
+	/** Less-specific next hop, or RTE_LPM6C_UNDEF_NEXT_HOP. */
+	uint32_t lsp_next_hop;
+	/** Table entries indexed by one address byte. */
+	struct rte_lpm6c_tbl_entry entries[RTE_LPM6C_TBL8_GROUP_NUM_ENTRIES];
+	/** Padding to cache-line boundary. */
+	uint8_t padding[RTE_LPM6C_TBL8_PADDING];
+};
+
+/** Rule entry structure. */
+struct rte_lpm6c_rule {
+	struct rte_ipv6_addr ip; /**< Rule IP address. */
+	uint32_t next_hop; /**< Rule next hop. */
+	uint8_t depth; /**< Rule depth. */
+};
+
+/** Rule hash table key. */
+struct rte_lpm6c_rule_key {
+	struct rte_ipv6_addr ip; /**< Rule IP address. */
+	uint32_t depth; /**< Rule depth. */
+};
+
+/** Metadata header for a tbl8 node. */
+struct __rte_cache_aligned rte_lpm6c_tbl8_hdr {
+	/** Owner table: TBL24_IND for tbl24, else parent tbl8 index. */
+	uint32_t owner_tbl_ind;
+	/** Entry index in the owner table pointing to this tbl8. */
+	uint32_t owner_entry_ind;
+
+	uint32_t nb_rule; /**< Number of rules stored in this tbl8. */
+	uint32_t nb_ext; /**< Number of external entries in this tbl8. */
+
+	uint8_t depth; /**< Prefix length (bits) covered by this tbl8. */
+	uint8_t lsp_depth; /**< Prefix length (bits) of less-specific rule. */
+};
+
+/**
+ * LPM6C structure.
+ *
+ * @warning
+ * @b EXPERIMENTAL: this structure is exposed in the public header to allow
+ * inlining of lookup functions; its layout is not ABI-stable and may change
+ * without prior notice while the API is experimental.
+ */
+struct rte_lpm6c {
+	uint32_t max_rules;              /**< Max number of rules. */
+	uint32_t used_rules;             /**< Used rules so far. */
+	uint32_t number_tbl8s;           /**< Number of tbl8s to allocate. */
+
+	uint32_t tbl8_pool_pos; /**< Current position in the free tbl8 pool. */
+
+	/* LPM tables. */
+	struct rte_hash *rules_tbl; /**< LPM rules hash table. */
+	struct rte_lpm6c_tbl8_hdr *tbl8_hdrs; /**< Array of tbl8 headers. */
+	uint32_t *tbl8_pool; /**< Pool of free tbl8 indexes. */
+
+	/* LPM metadata. */
+	char name[RTE_LPM6C_NAMESIZE];    /**< Name of the LPM object. */
+
+	/** Root tbl24 table. */
+	alignas(RTE_CACHE_LINE_SIZE) struct rte_lpm6c_tbl_entry
+			  tbl24[RTE_LPM6C_TBL24_NUM_ENTRIES];
+
+	alignas(RTE_CACHE_LINE_SIZE) struct rte_lpm6c_tbl8 tbl8[];
+			  /**< Flexible array of tbl8 tables. */
+};
+
+/** LPM6C configuration structure. */
+struct rte_lpm6c_config {
+	uint32_t max_rules;      /**< Max number of rules. */
+	uint32_t number_tbl8s;   /**< Number of tbl8s to allocate. */
+	int flags;               /**< This field is currently unused. */
+};
+
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Create an LPM object.
+ *
+ * @param name
+ *   LPM object name.
+ * @param socket_id
+ *   NUMA socket ID for LPM table memory allocation.
+ * @param config
+ *   Structure containing the configuration.
+ * @return
+ *   Handle to LPM object on success, NULL otherwise with rte_errno set
+ *   to an appropriate value. Possible rte_errno values include:
+ *    - EINVAL - invalid parameter passed to function.
+ *    - EEXIST - an LPM object with the same name already exists.
+ *    - ENOMEM - insufficient memory to allocate the LPM object.
+ */
+__rte_experimental
+struct rte_lpm6c *
+rte_lpm6c_create(const char *name, int socket_id,
+		const struct rte_lpm6c_config *config);
+
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Find an existing LPM object and return a pointer to it.
+ *
+ * @param name
+ *   Name of the LPM object as passed to rte_lpm6c_create().
+ * @return
+ *   Pointer to the LPM object, or NULL if not found with rte_errno
+ *   set appropriately. Possible rte_errno values include:
+ *    - ENOENT - required entry not available to return.
+ */
+__rte_experimental
+struct rte_lpm6c *
+rte_lpm6c_find_existing(const char *name);
+
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Free an LPM object.
+ *
+ * @param lpm
+ *   LPM object handle.
+ *   If lpm is NULL, no operation is performed.
+ */
+__rte_experimental
+void
+rte_lpm6c_free(struct rte_lpm6c *lpm);
+
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Add a rule to the LPM table.
+ *
+ * @param lpm
+ *   LPM object handle.
+ * @param ip
+ *   IP of the rule to be added to the LPM table.
+ * @param depth
+ *   Depth of the rule to be added to the LPM table.
+ * @param next_hop
+ *   Next hop of the rule to be added to the LPM table (21-bit value,
+ *   at most RTE_LPM6C_TBL8_BITMASK).
+ * @return
+ *   0 on success, negative value otherwise.
+ */
+__rte_experimental
+int
+rte_lpm6c_add(struct rte_lpm6c *lpm, const struct rte_ipv6_addr *ip,
+		  uint8_t depth, uint32_t next_hop);
+
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Check if a rule is present in the LPM table,
+ * and provide its next hop if it is.
+ *
+ * @param lpm
+ *   LPM object handle.
+ * @param ip
+ *   IP of the rule to be searched.
+ * @param depth
+ *   Depth of the rule to be searched.
+ * @param next_hop
+ *   Next hop of the rule (valid only if it is found).
+ * @return
+ *   1 if the rule exists, 0 if it does not, a negative value on failure.
+ */
+__rte_experimental
+int
+rte_lpm6c_is_rule_present(const struct rte_lpm6c *lpm,
+		const struct rte_ipv6_addr *ip, uint8_t depth,
+		uint32_t *next_hop);
+
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Delete a rule from the LPM table.
+ *
+ * @param lpm
+ *   LPM object handle.
+ * @param ip
+ *   IP of the rule to be deleted from the LPM table.
+ * @param depth
+ *   Depth of the rule to be deleted from the LPM table.
+ * @return
+ *   0 on success, negative value otherwise.
+ */
+__rte_experimental
+int
+rte_lpm6c_delete(struct rte_lpm6c *lpm, const struct rte_ipv6_addr *ip,
+		  uint8_t depth);
+
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Delete multiple rules from the LPM table.
+ *
+ * @param lpm
+ *   LPM object handle.
+ * @param ips
+ *   Array of IPs to be deleted from the LPM table.
+ * @param depths
+ *   Array of depths of the rules to be deleted from the LPM table.
+ * @param n
+ *   Number of rules to be deleted from the LPM table.
+ * @return
+ *   0 on success, negative value otherwise.
+ */
+__rte_experimental
+int
+rte_lpm6c_delete_bulk_func(struct rte_lpm6c *lpm,
+		const struct rte_ipv6_addr *ips, const uint8_t *depths,
+		unsigned int n);
+
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Delete all rules from the LPM table.
+ *
+ * @param lpm
+ *   LPM object handle.
+ */
+__rte_experimental
+void
+rte_lpm6c_delete_all(struct rte_lpm6c *lpm);
+
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Return the number of free tbl8 tables.
+ *
+ * @param lpm
+ *   LPM object handle.
+ * @return
+ *   Number of free tbl8 tables.
+ */
+__rte_experimental
+uint32_t
+rte_lpm6c_tbl8_available(const struct rte_lpm6c *lpm);
+
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Return the number of tbl8 tables currently in use.
+ *
+ * @param lpm
+ *   LPM object handle.
+ * @return
+ *   Number of tbl8 tables in use.
+ */
+__rte_experimental
+uint32_t
+rte_lpm6c_tbl8_in_use(const struct rte_lpm6c *lpm);
+
+/**
+ * Callback invoked for each rule by rte_lpm6c_rules_iterate_cb().
+ *
+ * @param cb_param
+ *   Opaque user context pointer.
+ * @param ip
+ *   Masked IPv6 prefix of the rule.
+ * @param depth
+ *   Prefix length (in bits) of the rule.
+ * @param next_hop
+ *   Next hop associated with the rule.
+ */
+typedef void (*rte_lpm6c_iter_cb_t)(void *cb_param,
+		const struct rte_ipv6_addr *ip, uint8_t depth,
+		uint32_t next_hop);
+
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Iterate over rules stored in the LPM table.
+ *
+ * @param lpm
+ *   LPM object handle.
+ * @param iter
+ *   Iterator state; initialize to 0 before the first call.
+ * @param ip
+ *   Output pointer to the rule's masked IPv6 prefix.
+ * @param depth
+ *   Output prefix length (in bits) of the rule.
+ * @param next_hop
+ *   Output next hop of the rule.
+ * @return
+ *   Non-negative rule position on success, -ENOENT when no more rules
+ *   remain, or negative error code on failure.
+ */
+__rte_experimental
+int32_t
+rte_lpm6c_rules_iterate(const struct rte_lpm6c *lpm, uint32_t *iter,
+		  const struct rte_ipv6_addr **ip, uint8_t *depth, uint32_t *next_hop);
+
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Iterate over all rules in the LPM table and invoke a callback for each.
+ *
+ * @param lpm
+ *   LPM object handle.
+ * @param cb
+ *   Callback function invoked for each rule.
+ * @param cb_param
+ *   Opaque user context pointer passed to cb.
+ */
+__rte_experimental
+void
+rte_lpm6c_rules_iterate_cb(const struct rte_lpm6c *lpm,
+		rte_lpm6c_iter_cb_t cb, void *cb_param);
+
+/**
+ * @internal
+ * Read a table entry as a raw 32-bit unsigned integer.
+ */
+static __rte_always_inline uint32_t
+__rte_lpm6c_entry(const struct rte_lpm6c_tbl_entry *entry)
+{
+	uint32_t entry_val;
+
+	memcpy(&entry_val, entry, sizeof(entry_val));
+
+	return entry_val;
+}
+
+/**
+ * @internal
+ * Read the root tbl24 entry indexed by the leading 3 bytes of ip.
+ */
+static __rte_always_inline uint32_t
+__rte_lpm6c_tbl24(const struct rte_lpm6c *lpm,
+		const struct rte_ipv6_addr *ip)
+{
+	uint32_t ind;
+
+	memcpy(&ind, ip->a, sizeof(ind));
+	ind = rte_be_to_cpu_32(ind) >> (32 - RTE_LPM6C_ROOT_LEVEL_BITS);
+
+	return __rte_lpm6c_entry(&lpm->tbl24[ind]);
+}
+
+/**
+ * @internal
+ * Load 8 unaligned big-endian bytes into a host-order 64-bit integer.
+ */
+static __rte_always_inline uint64_t
+__rte_lpm6c_ld_be64(const uint8_t *p)
+{
+	uint64_t v;
+
+	memcpy(&v, p, sizeof(v));
+	return rte_be_to_cpu_64(v);
+}
+
+/**
+ * @internal
+ * Compare the leading n bytes (1..15) of two IPv6 addresses split into
+ * host-order 64-bit halves by __rte_lpm6c_ld_be64().
+ *
+ * @return
+ *   Non-zero if the leading n bytes differ, 0 if they match.
+ */
+static __rte_always_inline uint64_t
+__rte_lpm6c_prefix_diff(uint64_t a_hi, uint64_t a_lo, uint64_t b_hi,
+		uint64_t b_lo, uint32_t n)
+{
+	uint64_t dh = a_hi ^ b_hi;	/* Differing bits in bytes 0..7. */
+
+	if (n < 8)
+		return dh >> (64 - 8 * n); /* Keep only the leading n bytes. */
+
+	if (n == 8)
+		return dh; /* Compare all of bytes 0..7. */
+
+	/* Compare bytes 0..7 and the leading (n - 8) bytes of the low half. */
+	return dh | ((a_lo ^ b_lo) >> (128 - 8 * n));
+}
+
+/**
+ * @internal
+ * Check whether the leading n bytes (1..15) of ip differ from a tbl8's
+ * stored prefix (which is 16-byte aligned).
+ *
+ * @return
+ *   true if the leading n bytes differ, false if they match.
+ */
+static __rte_always_inline bool
+__rte_lpm6c_ip_differs(const struct rte_ipv6_addr *ip,
+		const struct rte_lpm6c_tbl8 *tbl, uint32_t n)
+{
+#ifdef RTE_ARCH_X86
+	__m128i a;
+	__m128i b;
+	uint32_t eq;
+
+	static_assert(offsetof(struct rte_lpm6c_tbl8, ip) == 0 &&
+			alignof(struct rte_lpm6c_tbl8) >= 16,
+			"tbl8.ip must be 16-byte aligned");
+
+	/* Compare all 16 bytes at once; bit i of eq is 1 if byte i matches. */
+	a = _mm_loadu_si128((const __m128i *)(const void *)ip->a);
+	b = _mm_load_si128((const __m128i *)(const void *)tbl->ip.a);
+	eq = (uint32_t)_mm_movemask_epi8(_mm_cmpeq_epi8(a, b));
+
+	return (~eq & ((1U << n) - 1)) != 0;
+#else
+	return __rte_lpm6c_prefix_diff(
+			__rte_lpm6c_ld_be64(&ip->a[0]),
+			__rte_lpm6c_ld_be64(&ip->a[8]),
+			__rte_lpm6c_ld_be64(&tbl->ip.a[0]),
+			__rte_lpm6c_ld_be64(&tbl->ip.a[8]), n) != 0;
+#endif
+}
+
+/**
+ * @internal
+ * Look up an IPv6 address in the LPM table (C implementation).
+ *
+ * @return
+ *   -EINVAL for invalid arguments, -ENOENT on lookup miss, 0 on lookup hit.
+ */
+static __rte_always_inline int
+__rte_lpm6c_lookup(const struct rte_lpm6c *lpm, const struct rte_ipv6_addr *ip,
+		uint32_t *next_hop)
+{
+	uint32_t entry_val, tbl_ind, byte_ind, level, byte;
+	const struct rte_lpm6c_tbl8 *tbl;
+
+	/* Check user input arguments. */
+	if (unlikely(lpm == NULL) || (ip == NULL) || (next_hop == NULL))
+		return -EINVAL;
+
+	/* Start at the root tbl24 entry. */
+	byte_ind = RTE_LPM6C_ROOT_LEV_BYTES;
+	entry_val = __rte_lpm6c_tbl24(lpm, ip);
+
+	for (;;) {
+		tbl_ind = entry_val & RTE_LPM6C_TBL8_BITMASK;
+
+		if ((entry_val & RTE_LPM6C_VALID_EXT_ENTRY_BITMASK) !=
+				RTE_LPM6C_VALID_EXT_ENTRY_BITMASK) {
+			*next_hop = tbl_ind;
+			return (entry_val & RTE_LPM6C_LOOKUP_SUCCESS) ? 0 : -ENOENT;
+		}
+
+		/* Valid external entry: follow the link to the target tbl8. */
+		level = RTE_LPM6C_DEPTH(entry_val) + RTE_LPM6C_ROOT_LEV_BYTES - 1;
+		tbl = &lpm->tbl8[tbl_ind];
+
+		if (likely(level == byte_ind)) {
+			/*
+			 * No levels were skipped. Index ip->a[] with byte_ind
+			 * so the byte load does not depend on the entry load.
+			 */
+			byte = ip->a[byte_ind];
+			byte_ind++;
+		} else {
+			/*
+			 * Path compression skipped one or more levels: verify
+			 * that the IP prefix matches the target tbl8 prefix.
+			 * On mismatch, fall back to its less-specific rule.
+			 */
+			if (__rte_lpm6c_ip_differs(ip, tbl, level)) {
+				if (tbl->lsp_next_hop == RTE_LPM6C_UNDEF_NEXT_HOP)
+					return -ENOENT;
+				*next_hop = tbl->lsp_next_hop;
+				return 0;
+			}
+			byte = ip->a[level];
+			/* Advance byte_ind past the byte indexing this tbl8. */
+			byte_ind = level + 1;
+		}
+
+		/* Advance to the next table entry. */
+		entry_val = __rte_lpm6c_entry(&tbl->entries[byte]);
+	}
+}
+
+#if defined(RTE_ARCH_X86_64) && !defined(RTE_EXEC_ENV_WINDOWS)
+/**
+ * Defined when the x86-64 inline assembly lookups are enabled for this
+ * target. Otherwise, rte_lpm6c_lookup() and rte_lpm6c_lookup_bulk() use
+ * the C implementations.
+ */
+#define RTE_LPM6C_X86_64_ASM 1
+
+/**
+ * @internal
+ * Bit tested on the inline assembly lookup's ent output to detect a hit.
+ * Because a leaf entry is left directly in ent, this must match its valid bit.
+ */
+#define RTE_LPM6C_ASM_HIT                RTE_LPM6C_LOOKUP_SUCCESS
+
+/**
+ * @internal
+ * Additional bitfield constants for struct rte_lpm6c_tbl_entry (as a 32-bit
+ * word) needed by the inline assembly lookups: depth/level bit offset,
+ * valid_group flag, and the combined flags of an external tbl8 entry.
+ */
+#define RTE_LPM6C_ASM_DEPTH_SHIFT        21
+#define RTE_LPM6C_ASM_VALID_GROUP        0x40000000
+#define RTE_LPM6C_ASM_EXT_FLAGS \
+	(RTE_LPM6C_VALID_EXT_ENTRY_BITMASK | RTE_LPM6C_ASM_VALID_GROUP)
+
+/**
+ * @internal
+ * Negated top 11 bits (flags and level) expected for an external entry
+ * pointing to a tbl8 at the given level. Adding this to a 32-bit entry
+ * yields the tbl8 index (<= RTE_LPM6C_TBL8_BITMASK) if and only if the
+ * entry matches that level and has all external flags set; otherwise the
+ * unsigned sum exceeds RTE_LPM6C_TBL8_BITMASK while preserving bits 0..20.
+ */
+#define RTE_LPM6C_ASM_NEG_TOP(level) \
+	((int32_t)(0U - RTE_LPM6C_ASM_EXT_FLAGS - \
+	((uint32_t)(level) << RTE_LPM6C_ASM_DEPTH_SHIFT)))
+
+/* Internal macros for __rte_lpm6c_lookup_asm(); undefined below. */
+
+/* Load IPv6 bytes 0..3 as a 32-bit big-endian integer (byte 0 in MSB). */
+#ifdef __MOVBE__
+#define __RTE_LPM6C_ASM_LOAD_IP32 \
+	"movbe	(%[ip]), %k[ent]\n\t"
+#else
+#define __RTE_LPM6C_ASM_LOAD_IP32 \
+	"mov	(%[ip]), %k[ent]\n\t" \
+	"bswap	%k[ent]\n\t"
+#endif
+
+/*
+ * LOAD_IP: load the 16-byte IPv6 address into an XMM register.
+ * CMP_IP: compare it against tbl8.ip (ent holds lpm + tbl8_ind * tbl8_size)
+ * and place a 16-bit equality mask in ind (bit i is 1 if byte i matches).
+ * Uses VEX encoding when compiled with AVX enabled.
+ */
+#ifdef __AVX__
+#define __RTE_LPM6C_ASM_LOAD_IP \
+	"vmovdqu	(%[ip]), %[ipv]\n\t"
+#define __RTE_LPM6C_ASM_CMP_IP \
+	"vpcmpeqb	%c[tbl8_ip](%q[ent]), %[ipv], %[ipv]\n\t" \
+	"vpmovmskb	%[ipv], %k[ind]\n\t"
+#else
+#define __RTE_LPM6C_ASM_LOAD_IP \
+	"movdqu	(%[ip]), %[ipv]\n\t"
+#define __RTE_LPM6C_ASM_CMP_IP \
+	"pcmpeqb	%c[tbl8_ip](%q[ent]), %[ipv]\n\t" \
+	"pmovmskb	%[ipv], %k[ind]\n\t"
+#endif
+
+/*
+ * One unrolled trie hop to a tbl8 at level lvl using IPv6 address octet 'byte'.
+ * Adds the negated expected top bits to ent: if ent targets level lvl, ind
+ * receives the tbl8 index (<= ind_mask); otherwise ind exceeds ind_mask and
+ * control jumps to label 8. Because byte is a constant offset, the byte load
+ * does not depend on ent.
+ */
+#define __RTE_LPM6C_ASM_HOP(lvl, byte) \
+	"lea	%c[top" #lvl "](%q[ent]), %k[ind]\n\t" \
+	"cmp	%[ind_mask], %k[ind]\n\t" \
+	"ja	8f\n\t" \
+	"movzbl	" #byte "(%[ip]), %k[tmp]\n\t" \
+	"imul	%[tbl8_size], %q[ind], %q[ind]\n\t" \
+	"lea	%c[entries](%[lpm],%q[tmp],4), %q[tmp]\n\t" \
+	"mov	(%q[tmp],%q[ind]), %k[ent]\n\t"
+#endif /* RTE_LPM6C_X86_64_ASM */
+
+/**
+ * @internal
+ * Look up an IPv6 address using x86-64 inline assembly (falling back to
+ * __rte_lpm6c_lookup() on other targets).
+ *
+ * Matches __rte_lpm6c_lookup() on hits. On misses, *next_hop is always
+ * overwritten with an unspecified value (0 where __rte_lpm6c_lookup() would
+ * leave it unchanged).
+ *
+ * Optimizations over the compiled C lookup:
+ *
+ *   - Adding the negated expected top bits (see RTE_LPM6C_ASM_NEG_TOP()) and
+ *     performing one unsigned compare checks whether an entry targets the
+ *     immediate next tbl8 level while producing its tbl8 index.
+ *
+ *   - The first 4 levels are unrolled so expected top bits and IPv6 byte
+ *     offsets are immediate constants with no loop counters.
+ *
+ *   - On skipped levels, the 16-byte prefix is compared directly against the
+ *     aligned tbl8.ip memory operand with SSE and tzcnt/bsf, avoiding
+ *     shift-mask construction.
+ *
+ *   - The asm block performs no memory writes and does not branch on leaf
+ *     validity; ent and ind exit in registers and hit/miss status is decoded
+ *     in C. This lets the compiler keep *next_hop in a register, fold the hit
+ *     check into the caller's branch, and avoid branch mispredictions on mixed
+ *     hit/miss traffic.
+ *
+ * Expands inline (~400 bytes per call site) using compiler-allocated
+ * registers and C-derived struct offsets and bitmasks. Branch placement is
+ * left to the compiler (no manual 32-byte alignment guards for the Intel JCC
+ * erratum).
+ *
+ * @return
+ *   -EINVAL for invalid arguments, -ENOENT on lookup miss, 0 on lookup hit.
+ */
+static __rte_always_inline int
+__rte_lpm6c_lookup_asm(const struct rte_lpm6c *lpm,
+		const struct rte_ipv6_addr *ip, uint32_t *next_hop)
+{
+	/* Check user input arguments. */
+	if (unlikely(lpm == NULL) || (ip == NULL) || (next_hop == NULL))
+		return -EINVAL;
+
+#ifdef RTE_LPM6C_X86_64_ASM
+	/*
+	 * Register operands allocated by the compiler:
+	 *   ent       current 32-bit entry (holds result flags on exit, where
+	 *             RTE_LPM6C_ASM_HIT is the valid bit); during skipped-level
+	 *             handling, holds lpm + tbl8_ind * tbl8_size
+	 *   ind       entry minus expected top bits (tbl8 index/byte offset;
+	 *             holds next_hop on exit)
+	 *   top       negated expected top 11 bits for the next entry
+	 *             (generic loop)
+	 *   byte_ind  IPv6 byte index used for the current table (generic loop)
+	 *   tmp       scratch
+	 *   ipv       16-byte IPv6 address (skipped-level path only). Declared
+	 *             as an output operand rather than an xmm0 clobber so the
+	 *             compiler does not assume upper YMM bits were dirtied and
+	 *             emit a spurious vzeroupper when compiled with AVX.
+	 */
+	uint64_t ent, ind, top, byte_ind, tmp;
+	xmm_t ipv;
+
+	/* tbl24 is indexed with the leading 3 bytes loaded as a 32-bit word. */
+	static_assert(RTE_LPM6C_ROOT_LEVEL_BITS == 24 &&
+			RTE_LPM6C_ROOT_LEV_BYTES == 3,
+			"tbl24 root level must be 24 bits (3 bytes)");
+	/* Table entries are 32-bit words, indexed with scale 4. */
+	static_assert(sizeof(struct rte_lpm6c_tbl_entry) == 4,
+			"rte_lpm6c_tbl_entry must be 4 bytes");
+	/* External flags occupy the top 3 bits; ext_entry is the sign bit. */
+	static_assert(RTE_LPM6C_ASM_EXT_FLAGS == 0xE0000000,
+			"external flags must occupy top 3 bits");
+	/* Depth/level sits below the flags and above the 21-bit index. */
+	static_assert(RTE_LPM6C_DEPTH(0xFFU << RTE_LPM6C_ASM_DEPTH_SHIFT) ==
+			0xFF,
+			"depth shift must match RTE_LPM6C_DEPTH");
+	static_assert(RTE_LPM6C_TBL8_BITMASK ==
+			(1U << RTE_LPM6C_ASM_DEPTH_SHIFT) - 1,
+			"tbl8 bitmask must cover low 21 bits");
+	/* Leaf entries are returned in ent, so HIT must be the valid bit. */
+	static_assert(RTE_LPM6C_ASM_HIT == RTE_LPM6C_LOOKUP_SUCCESS,
+			"ASM hit mask must match RTE_LPM6C_LOOKUP_SUCCESS");
+	static_assert(RTE_LPM6C_UNDEF_NEXT_HOP == UINT32_MAX,
+			"undef next hop must be UINT32_MAX");
+	/* IPv6 address fits in one XMM register; tbl8.ip is 16-byte aligned. */
+	static_assert(sizeof(struct rte_ipv6_addr) == 16,
+			"IPv6 address must be 16 bytes");
+	static_assert((offsetof(struct rte_lpm6c, tbl8) +
+			offsetof(struct rte_lpm6c_tbl8, ip)) % 16 == 0 &&
+			sizeof(struct rte_lpm6c_tbl8) % 16 == 0 &&
+			alignof(struct rte_lpm6c) >= 16,
+			"tbl8.ip must be 16-byte aligned for SSE operands");
+
+	asm volatile (
+		/* Load the root tbl24 entry indexed by IPv6 bytes 0..2. */
+		__RTE_LPM6C_ASM_LOAD_IP32
+		"shr	$8, %k[ent]\n\t"
+		"mov	%c[tbl24](%[lpm],%q[ent],4), %k[ent]\n\t"
+
+		/* Unrolled hops for levels 1..4 (IPv6 bytes 3..6). */
+		__RTE_LPM6C_ASM_HOP(1, 3)
+		__RTE_LPM6C_ASM_HOP(2, 4)
+		__RTE_LPM6C_ASM_HOP(3, 5)
+		__RTE_LPM6C_ASM_HOP(4, 6)
+
+		/* Deeper than 4 hops: continue in generic loop at level 5. */
+		"mov	%[top5], %k[top]\n\t"
+		"mov	$6, %k[bi]\n\t"
+		"jmp	6f\n"
+
+		/*
+		 * 1: Skipped-level prefix mismatch: return the tbl8's
+		 * less-specific next hop if defined, or a lookup miss.
+		 */
+		"1:\n\t"
+		"mov	%c[tbl8_lsp](%q[ent]), %k[ind]\n\t"
+		"mov	%[valid], %k[ent]\n\t"
+		"cmp	$-1, %k[ind]\n\t"
+		"jne	9f\n\t"
+		"xor	%k[ent], %k[ent]\n\t"
+		"xor	%k[ind], %k[ind]\n\t"
+		"jmp	9f\n"
+
+		/*
+		 * 2: Slow path for ext_entry == 1 with valid or valid_group
+		 * clear. The library never creates such entries, but we match
+		 * __rte_lpm6c_lookup(): invalid entries return a leaf miss (3)
+		 * and valid_group is ignored.
+		 */
+		"2:\n\t"
+		"test	%[valid], %k[ent]\n\t"
+		"jz	3f\n\t"
+		"or	%[valid_group], %k[ent]\n\t"
+		"jmp	5f\n"
+		"3:\n\t"
+		"and	%[ind_mask], %k[ind]\n\t"
+		"xor	%k[ent], %k[ent]\n\t"
+		"jmp	9f\n"
+
+		/*
+		 * 4: External entry whose target level != next expected level
+		 * (levels were skipped). Verify that ip matches tbl8's prefix.
+		 */
+		"4:\n\t"
+		"cmp	%[ext_flags], %k[ent]\n\t"
+		"jb	2b\n"
+		"5:\n\t"
+		__RTE_LPM6C_ASM_LOAD_IP
+		"mov	%k[ent], %k[top]\n\t"
+		"and	%[ind_mask], %k[ent]\n\t"
+		/* Extract flags + level (top 11 bits). */
+		"shr	%[depth_shift], %k[top]\n\t"
+		"imul	%[tbl8_size], %q[ent], %q[ent]\n\t"
+		/* IPv6 byte index for this tbl8 (and prefix byte length). */
+		"lea	%c[skip_adj](%q[top]), %k[bi]\n\t"
+		/* Base (lpm + tbl8_ind * tbl8_size) for tbl8_* offsets. */
+		"add	%[lpm], %q[ent]\n\t"
+		/*
+		 * Compare all 16 bytes at once. Inverting the 16-bit equality
+		 * mask sets bits 16..31 (always non-zero), so tzcnt (bsf on
+		 * pre-BMI1 CPUs) yields the first mismatching byte index (or
+		 * 16 on full match).
+		 */
+		__RTE_LPM6C_ASM_CMP_IP
+		"not	%k[ind]\n\t"
+		"tzcnt	%k[ind], %k[ind]\n\t"
+		"cmp	%k[bi], %k[ind]\n\t"
+		"jb	1b\n\t"
+		/*
+		 * Address the IPv6 byte via top + skip_adj without waiting
+		 * on bi.
+		 */
+		"movzbl	%c[skip_adj](%[ip],%q[top]), %k[tmp]\n\t"
+		/* Negated expected top bits for level + 1: ~(top) << 21. */
+		"not	%k[top]\n\t"
+		"shl	%[depth_shift], %k[top]\n\t"
+		"mov	%c[entries](%q[ent],%q[tmp],4), %k[ent]\n"
+
+		/*
+		 * 6, 7: Generic hop loop; same logic as the unrolled hops,
+		 * keeping negated expected top bits in top and index in bi.
+		 */
+		"6:\n\t"
+		"lea	(%q[ent],%q[top]), %k[ind]\n\t"
+		"cmp	%[ind_mask], %k[ind]\n\t"
+		"ja	8f\n"
+		"7:\n\t"
+		"movzbl	1(%[ip],%q[bi]), %k[tmp]\n\t"
+		"imul	%[tbl8_size], %q[ind], %q[ind]\n\t"
+		"inc	%k[bi]\n\t"
+		"sub	%[level_one], %k[top]\n\t"
+		"lea	%c[entries](%[lpm],%q[tmp],4), %q[tmp]\n\t"
+		"mov	(%q[tmp],%q[ind]), %k[ent]\n\t"
+		"lea	(%q[ent],%q[top]), %k[ind]\n\t"
+		"cmp	%[ind_mask], %k[ind]\n\t"
+		"jbe	7b\n"
+
+		/*
+		 * 8: Entry did not match the expected next level. If ext_entry
+		 * (sign bit) is set, handle skipped levels at 4; otherwise it
+		 * is a leaf with flags in ent and its 21-bit next hop in ind.
+		 */
+		"8:\n\t"
+		"test	%k[ent], %k[ent]\n\t"
+		"js	4b\n\t"
+		"and	%[ind_mask], %k[ind]\n"
+		"9:\n"
+		: [ent] "=&r" (ent), [ind] "=&r" (ind), [top] "=&r" (top),
+		  [bi] "=&r" (byte_ind), [tmp] "=&r" (tmp), [ipv] "=x" (ipv)
+		: [lpm] "r" (lpm), [ip] "r" (ip),
+		  [tbl24] "i" (offsetof(struct rte_lpm6c, tbl24)),
+		  [entries] "i" (offsetof(struct rte_lpm6c, tbl8) +
+				offsetof(struct rte_lpm6c_tbl8, entries)),
+		  [tbl8_ip] "i" (offsetof(struct rte_lpm6c, tbl8) +
+				offsetof(struct rte_lpm6c_tbl8, ip)),
+		  [tbl8_lsp] "i" (offsetof(struct rte_lpm6c, tbl8) +
+				offsetof(struct rte_lpm6c_tbl8, lsp_next_hop)),
+		  [tbl8_size] "i" (sizeof(struct rte_lpm6c_tbl8)),
+		  [ind_mask] "i" (RTE_LPM6C_TBL8_BITMASK),
+		  [valid] "i" (RTE_LPM6C_LOOKUP_SUCCESS),
+		  [valid_group] "i" (RTE_LPM6C_ASM_VALID_GROUP),
+		  [ext_flags] "i" (RTE_LPM6C_ASM_EXT_FLAGS),
+		  [depth_shift] "i" (RTE_LPM6C_ASM_DEPTH_SHIFT),
+		  [level_one] "i" (1 << RTE_LPM6C_ASM_DEPTH_SHIFT),
+		  /* Offset converting (flags | level) to IPv6 byte index. */
+		  [skip_adj] "i" (RTE_LPM6C_ROOT_LEV_BYTES - 1 -
+				(int32_t)(RTE_LPM6C_ASM_EXT_FLAGS >>
+				RTE_LPM6C_ASM_DEPTH_SHIFT)),
+		  [top1] "i" (RTE_LPM6C_ASM_NEG_TOP(1)),
+		  [top2] "i" (RTE_LPM6C_ASM_NEG_TOP(2)),
+		  [top3] "i" (RTE_LPM6C_ASM_NEG_TOP(3)),
+		  [top4] "i" (RTE_LPM6C_ASM_NEG_TOP(4)),
+		  [top5] "i" (RTE_LPM6C_ASM_NEG_TOP(5))
+		/* Reads tables and IP only; no memory is modified. */
+		: "cc", "memory");
+
+	/* Silence unused-variable warnings for scratch output operands. */
+	RTE_SET_USED(top);
+	RTE_SET_USED(byte_ind);
+	RTE_SET_USED(tmp);
+	RTE_SET_USED(ipv);
+
+	/*
+	 * Store next_hop unconditionally and decode the hit bit in C so the
+	 * compiler can avoid a conditional store and fold the check into the
+	 * caller's branch.
+	 */
+	*next_hop = (uint32_t)ind;
+
+	return (ent & RTE_LPM6C_ASM_HIT) ? 0 : -ENOENT;
+#else
+	return __rte_lpm6c_lookup(lpm, ip, next_hop);
+#endif
+}
+
+#ifdef RTE_LPM6C_X86_64_ASM
+#undef __RTE_LPM6C_ASM_LOAD_IP32
+#undef __RTE_LPM6C_ASM_LOAD_IP
+#undef __RTE_LPM6C_ASM_CMP_IP
+#undef __RTE_LPM6C_ASM_HOP
+#endif
+
+/**
+ * @internal
+ * Bitfield helpers for __rte_lpm6c_lookup_bulk(), treating each table entry
+ * as a raw 32-bit word: ext_entry is bit 31, valid external entries have all
+ * three top flag bits set, and bits 21..31 ("top bits") hold (flags | level).
+ */
+#define RTE_LPM6C_BULK_EXT           0x80000000U
+#define RTE_LPM6C_BULK_FLAGS         0xE0000000U
+#define RTE_LPM6C_BULK_TOP_SHIFT     21
+/** @internal Expected top 11 bits of an external entry targeting level. */
+#define RTE_LPM6C_BULK_TOP(level) \
+	((RTE_LPM6C_BULK_FLAGS >> RTE_LPM6C_BULK_TOP_SHIFT) + (level))
+/**
+ * @internal
+ * Convert an entry's top 11 bits to the IPv6 byte index used to index its
+ * target tbl8 (which also equals the tbl8's prefix length in bytes).
+ */
+#define RTE_LPM6C_BULK_BYTE_IND(top) \
+	((top) - RTE_LPM6C_BULK_TOP(0) + RTE_LPM6C_ROOT_LEV_BYTES - 1)
+
+/**
+ * @internal
+ * Follow an external entry (ext_entry == 1) to a tbl8 at any level for
+ * __rte_lpm6c_lookup_bulk(), matching the behavior of __rte_lpm6c_lookup().
+ *
+ * @param lpm
+ *   LPM object handle.
+ * @param ip
+ *   IPv6 address being looked up.
+ * @param entry_val
+ *   Current 32-bit table entry.
+ * @param top
+ *   On entry, the expected top 11 bits if no levels were skipped; updated on
+ *   exit to the expected top bits for the following level.
+ * @return
+ *   Next 32-bit table entry. A leaf entry terminates this lane's walk,
+ *   including synthetic leaves returned for invalid external entries (miss)
+ *   or skipped-level prefix mismatches (less-specific next hop or miss).
+ */
+static __rte_always_inline uint32_t
+__rte_lpm6c_bulk_hop(const struct rte_lpm6c *lpm,
+		const struct rte_ipv6_addr *ip, uint32_t entry_val,
+		uint32_t *top)
+{
+	const struct rte_lpm6c_tbl8 *tbl;
+	uint32_t level, lsp_next_hop;
+
+	/* Treat invalid external entries as leaf misses (as in C lookup). */
+	if (unlikely((entry_val & RTE_LPM6C_LOOKUP_SUCCESS) == 0))
+		return 0;
+
+	level = RTE_LPM6C_DEPTH(entry_val) + RTE_LPM6C_ROOT_LEV_BYTES - 1;
+	tbl = &lpm->tbl8[entry_val & RTE_LPM6C_TBL8_BITMASK];
+
+	/*
+	 * If path compression skipped levels, verify that the IP prefix
+	 * matches the target tbl8's stored prefix.
+	 */
+	if (level != RTE_LPM6C_BULK_BYTE_IND(*top) &&
+			__rte_lpm6c_ip_differs(ip, tbl, level)) {
+		lsp_next_hop = tbl->lsp_next_hop;
+		if (lsp_next_hop == RTE_LPM6C_UNDEF_NEXT_HOP)
+			return 0;
+		return lsp_next_hop | RTE_LPM6C_LOOKUP_SUCCESS;
+	}
+
+	/* Advance to the target tbl8 and update expected top bits. */
+	*top = RTE_LPM6C_BULK_TOP(RTE_LPM6C_DEPTH(entry_val) + 1);
+
+	return __rte_lpm6c_entry(&tbl->entries[ip->a[level]]);
+}
+
+/**
+ * @internal
+ * Fast-path step for __rte_lpm6c_lookup_bulk() when an external entry targets
+ * the immediate next level; falls back to __rte_lpm6c_bulk_hop() otherwise.
+ */
+static __rte_always_inline uint32_t
+__rte_lpm6c_bulk_step(const struct rte_lpm6c *lpm,
+		const struct rte_ipv6_addr *ip, uint32_t entry_val,
+		uint32_t *top)
+{
+	uint32_t byte;
+
+	if (likely((entry_val >> RTE_LPM6C_BULK_TOP_SHIFT) == *top)) {
+		/*
+		 * No levels were skipped; no prefix check is needed. Derive
+		 * the byte index from *top so the load does not depend on
+		 * entry_val.
+		 */
+		byte = ip->a[RTE_LPM6C_BULK_BYTE_IND(*top)];
+		(*top)++;
+
+		return __rte_lpm6c_entry(&lpm->tbl8[entry_val &
+				RTE_LPM6C_TBL8_BITMASK].entries[byte]);
+	}
+
+	return __rte_lpm6c_bulk_hop(lpm, ip, entry_val, top);
+}
+
+/**
+ * @internal
+ * Extract the next hop from a leaf entry for __rte_lpm6c_lookup_bulk(),
+ * returning -1 on lookup miss.
+ */
+static __rte_always_inline int32_t
+__rte_lpm6c_bulk_result(uint32_t entry_val)
+{
+	return (entry_val & RTE_LPM6C_LOOKUP_SUCCESS) ?
+			(int32_t)(entry_val & RTE_LPM6C_TBL8_BITMASK) : -1;
+}
+
+/**
+ * @internal
+ * Look up multiple IPv6 addresses in an LPM table (C implementation).
+ *
+ * Processes four addresses in parallel, advancing all four one trie level
+ * per step to overlap memory latencies. Any trailing addresses (when n is
+ * not a multiple of four) are looked up individually.
+ *
+ * @return
+ *   -EINVAL for invalid arguments, 0 otherwise.
+ */
+static inline int
+__rte_lpm6c_lookup_bulk(const struct rte_lpm6c *lpm,
+		  const struct rte_ipv6_addr *ips,
+		  int32_t *next_hops, const unsigned int n)
+{
+	/* Current 32-bit table entries for the four active lanes. */
+	uint32_t e0, e1, e2, e3;
+	/* Expected top 11 bits for each lane's next non-skipping hop. */
+	uint32_t t0, t1, t2, t3;
+	uint32_t i0, i1, i2, i3;
+	uint32_t next_hop;
+	unsigned int i, n4;
+	const struct rte_ipv6_addr *ip;
+	/* End pointer for the 4-way interleaved loop. */
+	const struct rte_ipv6_addr *end;
+	int32_t *nh;
+
+	/* Check user input arguments. */
+	if (unlikely(lpm == NULL) || (ips == NULL) || (next_hops == NULL))
+		return -EINVAL;
+
+	n4 = n & ~3U;
+	nh = next_hops;
+	ip = ips;
+	end = ips + n4;
+
+	/* Verify bitfield layout assumptions used by RTE_LPM6C_BULK_*. */
+	static_assert(sizeof(struct rte_lpm6c_tbl_entry) == sizeof(uint32_t),
+			"rte_lpm6c_tbl_entry must be 32 bits");
+	static_assert(RTE_LPM6C_VALID_EXT_ENTRY_BITMASK ==
+			(RTE_LPM6C_BULK_EXT | RTE_LPM6C_LOOKUP_SUCCESS),
+			"valid ext mask must match bulk ext and hit bits");
+	static_assert((RTE_LPM6C_BULK_FLAGS &
+			RTE_LPM6C_VALID_EXT_ENTRY_BITMASK) ==
+			RTE_LPM6C_VALID_EXT_ENTRY_BITMASK,
+			"bulk flags must cover valid and ext bits");
+	static_assert(RTE_LPM6C_DEPTH(0xFFU << RTE_LPM6C_BULK_TOP_SHIFT) ==
+			0xFF,
+			"bulk top shift must match RTE_LPM6C_DEPTH");
+	static_assert(RTE_LPM6C_TBL8_BITMASK ==
+			(1U << RTE_LPM6C_BULK_TOP_SHIFT) - 1,
+			"tbl8 bitmask must cover low 21 bits");
+
+	for (; ip != end; ip += 4, nh += 4) {
+		/* Load root tbl24 entries for all four addresses. */
+		e0 = __rte_lpm6c_tbl24(lpm, &ip[0]);
+		e1 = __rte_lpm6c_tbl24(lpm, &ip[1]);
+		e2 = __rte_lpm6c_tbl24(lpm, &ip[2]);
+		e3 = __rte_lpm6c_tbl24(lpm, &ip[3]);
+
+		/* Without path compression, tbl24 leads to level 1 tbl8s. */
+		t0 = t1 = t2 = t3 = RTE_LPM6C_BULK_TOP(1);
+
+		/*
+		 * Subtract the expected top bits of an external entry
+		 * targeting level 1: matching entries yield their tbl8 index
+		 * (<= BITMASK), while any other entry exceeds BITMASK.
+		 */
+		i0 = e0 - (RTE_LPM6C_BULK_TOP(1) << RTE_LPM6C_BULK_TOP_SHIFT);
+		i1 = e1 - (RTE_LPM6C_BULK_TOP(1) << RTE_LPM6C_BULK_TOP_SHIFT);
+		i2 = e2 - (RTE_LPM6C_BULK_TOP(1) << RTE_LPM6C_BULK_TOP_SHIFT);
+		i3 = e3 - (RTE_LPM6C_BULK_TOP(1) << RTE_LPM6C_BULK_TOP_SHIFT);
+
+		if ((i0 | i1 | i2 | i3) <= RTE_LPM6C_TBL8_BITMASK) {
+			/*
+			 * Fast path: all four lanes enter level 1 tbl8s with
+			 * no skipped levels and no per-lane branches.
+			 */
+			e0 = __rte_lpm6c_entry(&lpm->tbl8[i0].entries[
+					ip[0].a[RTE_LPM6C_ROOT_LEV_BYTES]]);
+			e1 = __rte_lpm6c_entry(&lpm->tbl8[i1].entries[
+					ip[1].a[RTE_LPM6C_ROOT_LEV_BYTES]]);
+			e2 = __rte_lpm6c_entry(&lpm->tbl8[i2].entries[
+					ip[2].a[RTE_LPM6C_ROOT_LEV_BYTES]]);
+			e3 = __rte_lpm6c_entry(&lpm->tbl8[i3].entries[
+					ip[3].a[RTE_LPM6C_ROOT_LEV_BYTES]]);
+			t0 = t1 = t2 = t3 = RTE_LPM6C_BULK_TOP(2);
+		} else if ((e0 | e1 | e2 | e3) & RTE_LPM6C_BULK_EXT) {
+			/* Mixed case: follow external entries individually. */
+			if (e0 & RTE_LPM6C_BULK_EXT)
+				e0 = __rte_lpm6c_bulk_hop(lpm, &ip[0], e0, &t0);
+			if (e1 & RTE_LPM6C_BULK_EXT)
+				e1 = __rte_lpm6c_bulk_hop(lpm, &ip[1], e1, &t1);
+			if (e2 & RTE_LPM6C_BULK_EXT)
+				e2 = __rte_lpm6c_bulk_hop(lpm, &ip[2], e2, &t2);
+			if (e3 & RTE_LPM6C_BULK_EXT)
+				e3 = __rte_lpm6c_bulk_hop(lpm, &ip[3], e3, &t3);
+		}
+
+		/* Advance remaining external entries one level per step. */
+		while ((e0 | e1 | e2 | e3) & RTE_LPM6C_BULK_EXT) {
+			if (likely(e0 & RTE_LPM6C_BULK_EXT))
+				e0 = __rte_lpm6c_bulk_step(lpm, &ip[0], e0, &t0);
+			if (likely(e1 & RTE_LPM6C_BULK_EXT))
+				e1 = __rte_lpm6c_bulk_step(lpm, &ip[1], e1, &t1);
+			if (likely(e2 & RTE_LPM6C_BULK_EXT))
+				e2 = __rte_lpm6c_bulk_step(lpm, &ip[2], e2, &t2);
+			if (likely(e3 & RTE_LPM6C_BULK_EXT))
+				e3 = __rte_lpm6c_bulk_step(lpm, &ip[3], e3, &t3);
+		}
+
+		nh[0] = __rte_lpm6c_bulk_result(e0);
+		nh[1] = __rte_lpm6c_bulk_result(e1);
+		nh[2] = __rte_lpm6c_bulk_result(e2);
+		nh[3] = __rte_lpm6c_bulk_result(e3);
+	}
+
+	/* Look up the trailing 1..3 addresses individually. */
+	for (i = n4; i < n; i++)
+		next_hops[i] = __rte_lpm6c_lookup(lpm, &ips[i],
+				&next_hop) == 0 ? (int32_t)next_hop : -1;
+
+	return 0;
+}
+
+#ifdef RTE_LPM6C_X86_64_ASM
+/*
+ * Internal macros for __rte_lpm6c_lookup_bulk_asm(); undefined below.
+ * Four lookups ("lanes", j = 0..3) advance together; each lane uses two
+ * general-purpose registers:
+ *   e  current 32-bit table entry; temporarily holds lpm + tbl8_ind * tbl8_size
+ *      (base for tbl8_* displacements) during a skipped-level prefix check
+ *   l  encoded level/flags metadata (LV) for the table e came from (see below)
+ */
+
+/*
+ * LV encoding for an external entry targeting a tbl8:
+ *   LV = ((entry + ((ROOT_LEV_BYTES - 1) << DEPTH_SHIFT)) >> DEPTH_SHIFT)
+ *      = (flags << 8) + (level + ROOT_LEV_BYTES - 1)
+ * Its low byte (%b[l]) is the IPv6 byte index used to index that tbl8 (and
+ * also the tbl8's prefix length in bytes), incrementing by 1 per level.
+ * __RTE_LPM6C_BULK_LV_MIN is LV for flags == EXT_FLAGS and level == 0; any
+ * entry missing one of the three external flags produces a smaller value.
+ */
+#define __RTE_LPM6C_BULK_LV_ADD \
+	((RTE_LPM6C_ROOT_LEV_BYTES - 1) << RTE_LPM6C_ASM_DEPTH_SHIFT)
+#define __RTE_LPM6C_BULK_LV_MIN \
+	((RTE_LPM6C_ASM_EXT_FLAGS >> RTE_LPM6C_ASM_DEPTH_SHIFT) + \
+	RTE_LPM6C_ROOT_LEV_BYTES - 1)
+#define __RTE_LPM6C_BULK_LV(e, dst) \
+	"lea	%c[lv_add](%q[" #e "]), %k[" #dst "]\n\t" \
+	"shr	$" RTE_STR(RTE_LPM6C_ASM_DEPTH_SHIFT) ", %k[" #dst "]\n\t"
+
+/* Stage 0: load the root tbl24 entry indexed by IPv6 bytes 0..2. */
+#ifdef __MOVBE__
+#define __RTE_LPM6C_BULK_TBL24(j, e) \
+	"movbe	" #j "*16(%[ip]), %k[" #e "]\n\t" \
+	"shr	$8, %k[" #e "]\n\t" \
+	"mov	%c[tbl24](%[lpm],%q[" #e "],4), %k[" #e "]\n\t"
+#else
+#define __RTE_LPM6C_BULK_TBL24(j, e) \
+	"mov	" #j "*16(%[ip]), %k[" #e "]\n\t" \
+	"bswap	%k[" #e "]\n\t" \
+	"shr	$8, %k[" #e "]\n\t" \
+	"mov	%c[tbl24](%[lpm],%q[" #e "],4), %k[" #e "]\n\t"
+#endif
+
+/*
+ * Compare all 16 bytes of ip[j] against tbl8.ip (using VEX encoding under
+ * AVX). Inverting the 16-bit equality mask sets bits 16..31 (non-zero), so
+ * tzcnt (bsf on pre-BMI1 CPUs) puts the index of the first differing byte
+ * (or 16 if all bytes match) into tmp.
+ */
+#ifdef __AVX__
+#define __RTE_LPM6C_BULK_CMP_IP(j, e) \
+	"vmovdqu	" #j "*16(%[ip]), %[ipv]\n\t" \
+	"vpcmpeqb	%c[tbl8_ip](%q[" #e "]), %[ipv], %[ipv]\n\t" \
+	"vpmovmskb	%[ipv], %k[tmp]\n\t" \
+	"not	%k[tmp]\n\t" \
+	"tzcnt	%k[tmp], %k[tmp]\n\t"
+#else
+#define __RTE_LPM6C_BULK_CMP_IP(j, e) \
+	"movdqu	" #j "*16(%[ip]), %[ipv]\n\t" \
+	"pcmpeqb	%c[tbl8_ip](%q[" #e "]), %[ipv]\n\t" \
+	"pmovmskb	%[ipv], %k[tmp]\n\t" \
+	"not	%k[tmp]\n\t" \
+	"tzcnt	%k[tmp], %k[tmp]\n\t"
+#endif
+
+/*
+ * Stage 1, fast path (line A): follow an external entry targeting level 1
+ * using IPv6 byte 3 with no skipped-level check. Adding top1 yields the tbl8
+ * index (<= ind_mask) on match; any other entry exceeds ind_mask and branches
+ * to out to resume in the general path (line B).
+ */
+#define __RTE_LPM6C_BULK_A(j, e, l, out) \
+	"lea	%c[top1](%q[" #e "]), %k[" #l "]\n\t" \
+	"cmp	%[ind_mask], %k[" #l "]\n\t" \
+	"ja	" out "\n\t" \
+	"movzbl	" #j "*16+3(%[ip]), %k[tmp]\n\t" \
+	"imul	%[tbl8_size], %q[" #l "], %q[" #l "]\n\t" \
+	"lea	%c[entries](%[lpm],%q[tmp],4), %q[tmp]\n\t" \
+	"mov	(%q[tmp],%q[" #l "]), %k[" #e "]\n\t"
+
+/*
+ * Stage 1, general path (line B, label 3j): follow an external entry to a
+ * tbl8 at any level. Verifies the prefix whenever levels were skipped
+ * (level != 1), falling back to the tbl8's less-specific rule at 12j on
+ * mismatch. Entries with LV < lv_min branch to leaf unchanged (leaves are
+ * already final; unusual external entries are handled in the main loop).
+ */
+#define __RTE_LPM6C_BULK_B(j, e, l, leaf) \
+	"3" #j ":\n\t" \
+	__RTE_LPM6C_BULK_LV(e, l) \
+	"cmp	%[lv_min], %k[" #l "]\n\t" \
+	"jb	" leaf "\n\t" \
+	"and	%[ind_mask], %k[" #e "]\n\t" \
+	"imul	%[tbl8_size], %q[" #e "], %q[" #e "]\n\t" \
+	"add	%[lpm], %q[" #e "]\n\t" \
+	"cmp	$%c[lv_min]+1, %k[" #l "]\n\t" \
+	"je	11" #j "f\n\t" \
+	__RTE_LPM6C_BULK_CMP_IP(j, e) \
+	"cmp	%b[" #l "], %b[tmp]\n\t" \
+	"jb	12" #j "f\n" \
+	"11" #j ":\n\t" \
+	"movzbl	%c[ip_adj]+" #j "*16(%[ip],%q[" #l "]), %k[tmp]\n\t" \
+	"mov	%c[entries](%q[" #e "],%q[tmp],4), %k[" #e "]\n" \
+	"1" #j ":\n\t"
+
+/*
+ * One lane step in the main loop: skip leaves (ext_entry == 0), follow an
+ * external entry targeting the immediate next level inline, and divert
+ * skipped levels or unusual flags out of line to 5j.
+ */
+#define __RTE_LPM6C_BULK_NEXT(j, e, l) \
+	"test	%k[" #e "], %k[" #e "]\n\t" \
+	"jns	2" #j "f\n\t" \
+	"inc	%k[" #l "]\n\t" \
+	__RTE_LPM6C_BULK_LV(e, tmp) \
+	"cmp	%k[" #l "], %k[tmp]\n\t" \
+	"jne	5" #j "f\n\t" \
+	"and	%[ind_mask], %k[" #e "]\n\t" \
+	"movzbl	%c[ip_adj]+" #j "*16(%[ip],%q[" #l "]), %k[tmp]\n\t" \
+	"imul	%[tbl8_size], %q[" #e "], %q[" #e "]\n\t" \
+	"lea	%c[entries](%[lpm],%q[tmp],4), %q[tmp]\n\t" \
+	"mov	(%q[tmp],%q[" #e "]), %k[" #e "]\n" \
+	"2" #j ":\n\t"
+
+/*
+ * Branchlessly decode a leaf entry and store it to nh[j]: masking keeps
+ * (valid | next_hop), subtracting valid yields next_hop (>= 0) on hit or a
+ * negative value on miss, and cmovs replaces negative results with -1.
+ */
+#define __RTE_LPM6C_BULK_RESULT(j, e) \
+	"and	%[leaf_mask], %k[" #e "]\n\t" \
+	"sub	%[valid], %k[" #e "]\n\t" \
+	"cmovs	%k[miss], %k[" #e "]\n\t" \
+	"mov	%k[" #e "], " #j "*4(%[nh])\n\t"
+
+/* Advance to the next batch of four addresses, or exit at label 9. */
+#define __RTE_LPM6C_BULK_ADVANCE \
+	"add	$64, %[ip]\n\t" \
+	"add	$16, %[nh]\n\t" \
+	"cmp	%[end], %[ip]\n\t" \
+	"jne	1b\n\t" \
+	"jmp	9f\n"
+
+/* Set the sign flag if any of the four lanes still holds an external entry. */
+#define __RTE_LPM6C_BULK_ANY_EXT \
+	"mov	%k[e0], %k[tmp]\n\t" \
+	"or	%k[e1], %k[tmp]\n\t" \
+	"or	%k[e2], %k[tmp]\n\t" \
+	"or	%k[e3], %k[tmp]\n\t"
+
+/*
+ * Skipped-level prefix mismatch handler: load tbl8.lsp_next_hop and turn it
+ * into a synthetic leaf (valid if <= RTE_LPM6C_TBL8_BITMASK, invalid/0 if
+ * RTE_LPM6C_UNDEF_NEXT_HOP == UINT32_MAX), then resume at back##j. Valid next
+ * hops have bit 31 clear while UNDEF_NEXT_HOP has bit 31 set, so ORing valid
+ * (bit 29) sets SF iff lsp_next_hop is undefined.
+ */
+#define __RTE_LPM6C_BULK_LSP(lbl, j, e, back) \
+	lbl #j ":\n\t" \
+	"mov	%c[tbl8_lsp](%q[" #e "]), %k[" #e "]\n\t" \
+	"xor	%k[tmp], %k[tmp]\n\t" \
+	"or	%[valid], %k[" #e "]\n\t" \
+	"cmovs	%k[tmp], %k[" #e "]\n\t" \
+	"jmp	" back #j "b\n"
+
+/*
+ * Out-of-line slow paths for lane j (skipped levels, unusual flags, LSP):
+ *  - 5j: loop slow path; tmp holds LV of an entry that did not match the next
+ *    consecutive level: skipped levels (4j) or unusual external flags (7j).
+ *  - 7j: slow path for ext_entry == 1 with valid or valid_group clear. The
+ *    library never creates such entries, but we match the C lookup: invalid
+ *    entries become leaf misses (15j); valid_group is ignored.
+ */
+#define __RTE_LPM6C_BULK_REST(j, e, l) \
+	__RTE_LPM6C_BULK_LSP("12", j, e, "1") \
+	"5" #j ":\n\t" \
+	"cmp	%[lv_min], %k[tmp]\n\t" \
+	"jb	7" #j "f\n\t" \
+	"mov	%k[tmp], %k[" #l "]\n" \
+	"4" #j ":\n\t" \
+	"and	%[ind_mask], %k[" #e "]\n\t" \
+	"imul	%[tbl8_size], %q[" #e "], %q[" #e "]\n\t" \
+	"add	%[lpm], %q[" #e "]\n\t" \
+	__RTE_LPM6C_BULK_CMP_IP(j, e) \
+	"cmp	%b[" #l "], %b[tmp]\n\t" \
+	"jb	8" #j "f\n\t" \
+	"movzbl	%c[ip_adj]+" #j "*16(%[ip],%q[" #l "]), %k[tmp]\n\t" \
+	"mov	%c[entries](%q[" #e "],%q[tmp],4), %k[" #e "]\n\t" \
+	"jmp	2" #j "b\n" \
+	"7" #j ":\n\t" \
+	"test	%[valid], %k[" #e "]\n\t" \
+	"jz	15" #j "f\n\t" \
+	__RTE_LPM6C_BULK_LV(e, l) \
+	"or	$%c[lv_min]-%c[lv_byte0], %k[" #l "]\n\t" \
+	"jmp	4" #j "b\n" \
+	"15" #j ":\n\t" \
+	"xor	%k[" #e "], %k[" #e "]\n\t" \
+	"jmp	2" #j "b\n" \
+	__RTE_LPM6C_BULK_LSP("8", j, e, "2")
+#endif /* RTE_LPM6C_X86_64_ASM */
+
+/**
+ * @internal
+ * Look up multiple IPv6 addresses in an LPM table using inline assembly.
+ *
+ * Produces the same results as __rte_lpm6c_lookup_bulk(). On x86-64
+ * non-Windows targets (when RTE_LPM6C_X86_64_ASM is defined), this
+ * expands a 4-way interleaved inline assembly lookup (~2 KB of code) that
+ * advances four addresses one trie level per stage so independent memory
+ * loads overlap; individual lanes diverge only when their paths differ (such
+ * as skipped levels or early leaves). On other targets it falls back to
+ * __rte_lpm6c_lookup_bulk().
+ *
+ * @return
+ *   -EINVAL for invalid arguments, 0 otherwise.
+ */
+static inline int
+__rte_lpm6c_lookup_bulk_asm(const struct rte_lpm6c *lpm,
+		  const struct rte_ipv6_addr *ips,
+		  int32_t *next_hops, const unsigned int n)
+{
+#ifdef RTE_LPM6C_X86_64_ASM
+	/*
+	 * Register operands allocated by the compiler:
+	 *   e0..e3, l0..l3  entry and LV state for the four active lanes
+	 *   tmp             scratch
+	 *   ipv             16-byte IPv6 address (skipped-level path only);
+	 *                   declared as an operand rather than an xmm clobber
+	 *                   to avoid spurious vzeroupper under AVX
+	 *   ip, nh          current batch pointers
+	 *   lpm, miss       LPM table base and -1 (miss sentinel)
+	 * This uses 13 of the 15 general-purpose registers (excluding rsp);
+	 * end is passed as a memory operand so compilation succeeds even when
+	 * frame pointers are enabled (reserving rbp).
+	 */
+	const unsigned int n4 = n & ~3U;
+	const struct rte_ipv6_addr *ip, *end;
+	uint64_t e0, e1, e2, e3, l0, l1, l2, l3, tmp;
+	uint32_t next_hop;
+	int32_t *nh;
+	unsigned int i;
+	xmm_t ipv;
+
+	/* Check user input arguments. */
+	if (unlikely(lpm == NULL) || (ips == NULL) || (next_hops == NULL))
+		return -EINVAL;
+
+	/* tbl24 is indexed with the leading 3 bytes loaded as a 32-bit word. */
+	static_assert(RTE_LPM6C_ROOT_LEVEL_BITS == 24 &&
+			RTE_LPM6C_ROOT_LEV_BYTES == 3,
+			"tbl24 root level must be 24 bits (3 bytes)");
+	/* Table entries are 32-bit words, indexed with scale 4. */
+	static_assert(sizeof(struct rte_lpm6c_tbl_entry) == 4,
+			"rte_lpm6c_tbl_entry must be 4 bytes");
+	/* External flags occupy the top 3 bits; ext_entry is the sign bit. */
+	static_assert(RTE_LPM6C_ASM_EXT_FLAGS == 0xE0000000,
+			"external flags must occupy top 3 bits");
+	static_assert(RTE_LPM6C_LOOKUP_SUCCESS == 0x20000000,
+			"lookup success bit must be 0x20000000");
+	/* Depth/level sits below the flags and above the 21-bit index. */
+	static_assert(RTE_LPM6C_DEPTH(0xFFU << RTE_LPM6C_ASM_DEPTH_SHIFT) ==
+			0xFF,
+			"depth shift must match RTE_LPM6C_DEPTH");
+	static_assert(RTE_LPM6C_TBL8_BITMASK ==
+			(1U << RTE_LPM6C_ASM_DEPTH_SHIFT) - 1,
+			"tbl8 bitmask must cover low 21 bits");
+	/* Low byte of LV must equal the IPv6 byte index for the table level. */
+	static_assert((__RTE_LPM6C_BULK_LV_MIN & 0xFF) ==
+			RTE_LPM6C_ROOT_LEV_BYTES - 1,
+			"bulk LV min low byte must match root level bytes - 1");
+	static_assert(RTE_LPM6C_UNDEF_NEXT_HOP == UINT32_MAX,
+			"undef next hop must be UINT32_MAX");
+	/* Batch strides are 4 * 16 B for ips and 4 * 4 B for next_hops. */
+	static_assert(sizeof(struct rte_ipv6_addr) == 16 &&
+			sizeof(*next_hops) == 4,
+			"bulk strides must be 16 B for ips and 4 B for hops");
+	/* tbl8.ip must be 16-byte aligned for SSE memory operands. */
+	static_assert((offsetof(struct rte_lpm6c, tbl8) +
+			offsetof(struct rte_lpm6c_tbl8, ip)) % 16 == 0 &&
+			sizeof(struct rte_lpm6c_tbl8) % 16 == 0 &&
+			alignof(struct rte_lpm6c) >= 16,
+			"tbl8.ip must be 16-byte aligned for SSE operands");
+
+	ip = ips;
+	end = ips + n4;
+	nh = next_hops;
+
+	if (n4 != 0) {
+		asm volatile (
+			/* 1: Batch loop over four IPv6 addresses. */
+			"1:\n\t"
+			__RTE_LPM6C_BULK_TBL24(0, e0)
+			__RTE_LPM6C_BULK_TBL24(1, e1)
+			__RTE_LPM6C_BULK_TBL24(2, e2)
+			__RTE_LPM6C_BULK_TBL24(3, e3)
+
+			/*
+			 * Stage 1, line A (fast path): assume all four lanes
+			 * enter level 1 tbl8s. On the first lane that does
+			 * not, initialize LV for earlier lanes (61..63) and
+			 * hand off to line B (30..33).
+			 */
+			__RTE_LPM6C_BULK_A(0, e0, l0, "30f")
+			__RTE_LPM6C_BULK_A(1, e1, l1, "61f")
+			__RTE_LPM6C_BULK_A(2, e2, l2, "62f")
+			__RTE_LPM6C_BULK_A(3, e3, l3, "63f")
+			__RTE_LPM6C_BULK_ANY_EXT
+			"js	5f\n"
+
+			/* 3: All four lanes have reached leaf entries. */
+			"3:\n\t"
+			__RTE_LPM6C_BULK_RESULT(0, e0)
+			__RTE_LPM6C_BULK_RESULT(1, e1)
+			__RTE_LPM6C_BULK_RESULT(2, e2)
+			__RTE_LPM6C_BULK_RESULT(3, e3)
+			__RTE_LPM6C_BULK_ADVANCE
+
+			/*
+			 * 5, 61..63: Record level 1 LV for lanes that already
+			 * completed line A before entering the loop (2) or
+			 * line B (31..33).
+			 */
+			"5:\n\t"
+			"mov	$%c[lv_min]+1, %k[l0]\n\t"
+			"mov	$%c[lv_min]+1, %k[l1]\n\t"
+			"mov	$%c[lv_min]+1, %k[l2]\n\t"
+			"mov	$%c[lv_min]+1, %k[l3]\n\t"
+			"jmp	2f\n"
+			"61:\n\t"
+			"mov	$%c[lv_min]+1, %k[l0]\n\t"
+			"jmp	31f\n"
+			"62:\n\t"
+			"mov	$%c[lv_min]+1, %k[l0]\n\t"
+			"mov	$%c[lv_min]+1, %k[l1]\n\t"
+			"jmp	32f\n"
+			"63:\n\t"
+			"mov	$%c[lv_min]+1, %k[l0]\n\t"
+			"mov	$%c[lv_min]+1, %k[l1]\n\t"
+			"mov	$%c[lv_min]+1, %k[l2]\n\t"
+			"jmp	33f\n"
+
+			/*
+			 * 60: Lane 0's tbl24 entry is not a normal external
+			 * entry. If none of the four lanes has ext_entry set,
+			 * all four are tbl24 leaves; jump straight to 3.
+			 */
+			"60:\n\t"
+			__RTE_LPM6C_BULK_ANY_EXT
+			"js	10f\n\t"
+			"jmp	3b\n"
+
+			/* Stage 1, line B (general path): any tbl8 level. */
+			__RTE_LPM6C_BULK_B(0, e0, l0, "60b")
+			__RTE_LPM6C_BULK_B(1, e1, l1, "11f")
+			__RTE_LPM6C_BULK_B(2, e2, l2, "12f")
+			__RTE_LPM6C_BULK_B(3, e3, l3, "13f")
+
+			/* 2: Main loop, one level per stage until done. */
+			"2:\n\t"
+			__RTE_LPM6C_BULK_NEXT(0, e0, l0)
+			__RTE_LPM6C_BULK_NEXT(1, e1, l1)
+			__RTE_LPM6C_BULK_NEXT(2, e2, l2)
+			__RTE_LPM6C_BULK_NEXT(3, e3, l3)
+			__RTE_LPM6C_BULK_ANY_EXT
+			"js	2b\n\t"
+			__RTE_LPM6C_BULK_RESULT(0, e0)
+			__RTE_LPM6C_BULK_RESULT(1, e1)
+			__RTE_LPM6C_BULK_RESULT(2, e2)
+			__RTE_LPM6C_BULK_RESULT(3, e3)
+			__RTE_LPM6C_BULK_ADVANCE
+
+			__RTE_LPM6C_BULK_REST(0, e0, l0)
+			__RTE_LPM6C_BULK_REST(1, e1, l1)
+			__RTE_LPM6C_BULK_REST(2, e2, l2)
+			__RTE_LPM6C_BULK_REST(3, e3, l3)
+			"9:\n"
+			: [e0] "=&r" (e0), [e1] "=&r" (e1), [e2] "=&r" (e2),
+			  [e3] "=&r" (e3), [l0] "=&r" (l0), [l1] "=&r" (l1),
+			  [l2] "=&r" (l2), [l3] "=&r" (l3), [tmp] "=&r" (tmp),
+			  [ipv] "=&x" (ipv), [ip] "+&r" (ip), [nh] "+&r" (nh)
+			: [lpm] "r" (lpm), [end] "m" (end),
+			  [miss] "r" (UINT32_MAX),
+			  [tbl24] "i" (offsetof(struct rte_lpm6c, tbl24)),
+			  [entries] "i" (offsetof(struct rte_lpm6c, tbl8) +
+				offsetof(struct rte_lpm6c_tbl8, entries)),
+			  [tbl8_ip] "i" (offsetof(struct rte_lpm6c, tbl8) +
+				offsetof(struct rte_lpm6c_tbl8, ip)),
+			  [tbl8_lsp] "i" (offsetof(struct rte_lpm6c, tbl8) +
+				offsetof(struct rte_lpm6c_tbl8, lsp_next_hop)),
+			  [tbl8_size] "i" (sizeof(struct rte_lpm6c_tbl8)),
+			  [ind_mask] "i" (RTE_LPM6C_TBL8_BITMASK),
+			  [leaf_mask] "i" (RTE_LPM6C_TBL8_BITMASK |
+				RTE_LPM6C_LOOKUP_SUCCESS),
+			  [valid] "i" (RTE_LPM6C_LOOKUP_SUCCESS),
+			  [top1] "i" (RTE_LPM6C_ASM_NEG_TOP(1)),
+			  [lv_add] "i" (__RTE_LPM6C_BULK_LV_ADD),
+			  [lv_min] "i" (__RTE_LPM6C_BULK_LV_MIN),
+			  [lv_byte0] "i" (RTE_LPM6C_ROOT_LEV_BYTES - 1),
+			  /* Displacement converting LV to IPv6 byte index. */
+			  [ip_adj] "i" (-(int32_t)(RTE_LPM6C_ASM_EXT_FLAGS >>
+				RTE_LPM6C_ASM_DEPTH_SHIFT))
+			/* Reads tables and ips; writes next_hops. */
+			: "cc", "memory");
+
+		/* Silence unused warnings for scratch output operands. */
+		RTE_SET_USED(e0);
+		RTE_SET_USED(e1);
+		RTE_SET_USED(e2);
+		RTE_SET_USED(e3);
+		RTE_SET_USED(l0);
+		RTE_SET_USED(l1);
+		RTE_SET_USED(l2);
+		RTE_SET_USED(l3);
+		RTE_SET_USED(tmp);
+		RTE_SET_USED(ipv);
+		RTE_SET_USED(ip);
+		RTE_SET_USED(nh);
+	}
+
+	/* Look up the trailing 1..3 addresses individually. */
+	for (i = n4; i < n; i++)
+		next_hops[i] = __rte_lpm6c_lookup_asm(lpm, &ips[i],
+				&next_hop) == 0 ? (int32_t)next_hop : -1;
+
+	return 0;
+#else
+	return __rte_lpm6c_lookup_bulk(lpm, ips, next_hops, n);
+#endif
+}
+
+#ifdef RTE_LPM6C_X86_64_ASM
+#undef __RTE_LPM6C_BULK_LV_ADD
+#undef __RTE_LPM6C_BULK_LV_MIN
+#undef __RTE_LPM6C_BULK_LV
+#undef __RTE_LPM6C_BULK_TBL24
+#undef __RTE_LPM6C_BULK_CMP_IP
+#undef __RTE_LPM6C_BULK_A
+#undef __RTE_LPM6C_BULK_B
+#undef __RTE_LPM6C_BULK_NEXT
+#undef __RTE_LPM6C_BULK_RESULT
+#undef __RTE_LPM6C_BULK_ADVANCE
+#undef __RTE_LPM6C_BULK_ANY_EXT
+#undef __RTE_LPM6C_BULK_LSP
+#undef __RTE_LPM6C_BULK_REST
+#endif
+
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Return the number of rules currently stored in the LPM table.
+ *
+ * @param lpm
+ *   LPM object handle.
+ * @return
+ *   Number of active rules.
+ */
+__rte_experimental
+uint32_t
+rte_lpm6c_used_rules(const struct rte_lpm6c *lpm);
+
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Look up an IPv6 address in the LPM table.
+ *
+ * @param lpm
+ *   LPM object handle.
+ * @param ip
+ *   IPv6 address to look up in the LPM table.
+ * @param next_hop
+ *   Next hop of the most specific matching rule (valid on lookup hit only;
+ *   may be overwritten with an unspecified value on lookup miss).
+ * @return
+ *   -EINVAL for invalid arguments, -ENOENT on lookup miss, 0 on lookup hit.
+ */
+__rte_experimental
+static inline int
+rte_lpm6c_lookup(const struct rte_lpm6c *lpm, const struct rte_ipv6_addr *ip,
+		uint32_t *next_hop)
+{
+#ifdef RTE_LPM6C_X86_64_ASM
+	return __rte_lpm6c_lookup_asm(lpm, ip, next_hop);
+#else
+	return __rte_lpm6c_lookup(lpm, ip, next_hop);
+#endif
+}
+
+/**
+ * @warning
+ * @b EXPERIMENTAL: this API may change without prior notice.
+ *
+ * Look up multiple IPv6 addresses in an LPM table.
+ *
+ * Processes four addresses in parallel, advancing all four one trie level
+ * per step to overlap memory latencies. Any trailing addresses (when n is
+ * not a multiple of four) are looked up individually.
+ *
+ * @param lpm
+ *   LPM object handle.
+ * @param ips
+ *   Array of IPv6 addresses to look up in the LPM table.
+ * @param next_hops
+ *   Output array of 32-bit signed integers; each entry receives the next hop
+ *   of the most specific matching rule on hit, or -1 on lookup miss.
+ * @param n
+ *   Number of elements in the ips and next_hops arrays.
+ * @return
+ *   -EINVAL for invalid arguments, 0 otherwise.
+ */
+__rte_experimental
+static inline int
+rte_lpm6c_lookup_bulk(const struct rte_lpm6c *lpm,
+		  const struct rte_ipv6_addr *ips,
+		  int32_t *next_hops, const unsigned int n)
+{
+#ifdef RTE_LPM6C_X86_64_ASM
+	return __rte_lpm6c_lookup_bulk_asm(lpm, ips, next_hops, n);
+#else
+	return __rte_lpm6c_lookup_bulk(lpm, ips, next_hops, n);
+#endif
+}
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
-- 
2.37.0


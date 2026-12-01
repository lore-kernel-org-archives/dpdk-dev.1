Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE31606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 23:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDaeuG8x
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C0356402DD;
	Wed,  2 Dec 2026 00:13:55 +0100 (CET)
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com
 [209.85.222.173])
 by mails.dpdk.org (Postfix) with ESMTPS id 521E5402D5
 for <dev@dpdk.org>; Wed,  2 Dec 2026 00:13:54 +0100 (CET)
Received: by mail-qk1-f173.google.com with SMTP id
 af79cd13be357-94a08e4f95eso557714285a.1
 for <dev@dpdk.org>; Tue, 01 Dec 2026 15:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796166833; x=1796771633; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ewzb2Ou/7xNzht8aNna5zT7JYGBpSvJ7xncGa4T+5K8=;
 b=iDaeuG8xanElp5MjKokU0gLlKxk2wwJ8lS93spySdR7lNI0SrchdxMk4KLHUDoeM2V
 v8o4V+nTB5+1Z16tMSqYKKIGNHxM+SCLwjKhJ17GgT3zg7rrF07v13dHr4PGJ1yXOYVy
 ZV1zxkny+bVgNxDit32xTajxRglV1i1qBPfH0jVHx3+ifI4k68Hd4fxMdm6SdLq8NeFQ
 kaRXYARwkH38RTMT0szpxMi6GYTCbX8Q/6F1i+TTlGGY5qwQRE/ljzVqLrIzW7bhkZZn
 jW1hKpwlqtjRT3UqgRx2bN7ym2AHfM+ELprvC/f5WURc2LZmmd1v7jCb6WukLiXfBDH6
 TOjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796166833; x=1796771633;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ewzb2Ou/7xNzht8aNna5zT7JYGBpSvJ7xncGa4T+5K8=;
 b=jp19+Z4DjVPn2MlGLo0lEdTM1KcVBznFc83Njraq7eq6gdPaerVXlIldFMLZ57gdml
 QAUjURDEDoMqprblSf1LlPlwemmiOPe65351EjtkmcJvb1UhFm6/GMUzS4kbVyj7ocUw
 57iOTuBYLu2GeUS4RKjY9o1UlE/eS7j6GPymSuSdaf1jTp/mxgH0KhBgNsrXshqMDB7Y
 03RQwPAkInMHHgetQ7Avi09GY2qpjGxKPB2IqBGAid3wuTSgcWXzhtEDRYQOtm2EnOCc
 Sl6x3kTUICUkR6HGU6O1giuKV59/ukIopOaj+L7CMyZffH9/3h6A9UXerfsuus0ePdp0
 f/wA==
X-Gm-Message-State: APuU4Z87DNVwcQD+RnPTAd8mSJF0PLobUIT8qMVp8SV4qOcZx5pWbAvt
 JM+Jh1gyP5bIL/oIjHJFAMhbwxAx15x9vQhJubG2mvrtJs6s0vNZI/7vzzBgnRXV
X-Gm-Gg: AZFdTZfpEdtR/rqrY3lzg26OJMigMRXxUROnQDKjTrAFhe8WEvU2n1eV3qxBMN4xbKQ
 J0DXrLTZSFviUMPe0/jwUIH+NoyJi/8Ly6kFUgFw/lPkAFb1kUfaMXge+4IY9Egw0zEVRETUphJ
 HjgvSoq1NKH8FQGwxq/v6/oClwAC/Ma1DgdKDJ5dDCvvRV/9XDu/hd8Wv9Bhy4fCWxm5vhlqBDz
 qe5jdARxtXhUh8FG02TWgYbHUdXjl3Ft6STycMjvt8SLwrrBXEJ+7KgfM0HxwgJzzv59lEaQkuZ
 e/bTrf+8IS5kRi32AD5YFD/9ac466GF7iutstVBSDdezVesALCO8AUV4ABUJp1Wq1bgFEDrJjLF
 ORWxj7xq0ZCgDwwUh57h13G3+glQrgvgW7E+89nHKHVaSbNeS1aqjmEOQpiAcyguZg6/YbMxMVr
 8+p7bTe9/FQVnUwwSwHXdDkffDo9zz8Pt7XoNn3b1WlfdMO8qFQhTrvhWO31Ukk5O4IbgQ6Zy+y
 E700CKddCiMDFsAFFQpLKmf5PptennjkYFzxHym2FCqQSBHfmz/gVeY4HEmC8FgvxDYtcgJ82JE
 gxXt9TTYKQslFFtBel38tFa52lnM3bj0i4ShSs6snmnKS2QCV6n0DjqNORgMQWTLZ/R+qvX+fwo
 OapE336WKjeQpbS3apzwnct6v+30NX31ZDClIdGQ4C7hhUFK6v+ykeoj/pQ/bcs3mhWs8ZcxjPv
 E=
X-Received: by 2002:a05:620a:838f:b0:93e:96e0:25a5 with SMTP id
 af79cd13be357-949ba9fccb4mr7061049885a.41.1796166833145; 
 Tue, 01 Dec 2026 15:13:53 -0800 (PST)
Received: from bos-lhvwah.bos01.corp.akamai.com
 (g2001-4878-8037-0700-526b-8dff-fef6-cfbf.deploy.static.akamaitechnologies.com.
 [2001:4878:8037:700:526b:8dff:fef6:cfbf])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a536b891asm334989485a.9.2026.12.01.15.13.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 15:13:51 -0800 (PST)
From: Robert Sanford <rsanford2@gmail.com>
To: dev@dpdk.org
Cc: vladimir.medvedkin@intel.com, maxime@leroys.fr,
 Robert Sanford <rsanford@akamai.com>, stable@dpdk.org
Subject: [PATCH] fib6: fix tbl8 over-reservation for sibling prefixes
Date: Tue,  1 Dec 2026 18:13:24 -0500
Message-Id: <20261201231324.722109-1-rsanford2@gmail.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Robert Sanford <rsanford@akamai.com>

count_empty_levels() treats the tbl8 levels from
RTE_ALIGN_CEIL(parent depth, 8) to RTE_ALIGN_CEIL(depth, 8) as the
node's own. When the parent depth is a multiple of 8 and the node has a
sibling, the sibling already occupies the level at the parent depth,
and the node counts it again. Each such ADD reserves one tbl8 group too
many, so ADD fails with -ENOSPC while groups are still free.

For example, 2001:db8:aa00::/48 and 2001:db8:aa80::/48 sit below a /40
branch node and use three tbl8 groups, but four are reserved. On a real
table of 921,787 IPv6 prefixes, 1,553,579 groups were reserved for
1,495,269 used.

Skip the level at the parent depth when the node has a sibling. DEL
runs the same count before it removes the node, so ADD and DEL stay
balanced.

Fixes: 7ff51847e270 ("fib6: fix tbl8 reservation drift in trie")
Cc: stable@dpdk.org

Signed-off-by: Robert Sanford <rsanford@akamai.com>
---
 app/test/test_fib6.c    | 128 ++++++++++++++++++++++++++++++++++++++++
 lib/fib/trie.c          |   7 +++
 lib/rib/rib6_internal.h |   4 ++
 lib/rib/rte_rib6.c      |   9 +++
 4 files changed, 148 insertions(+)

diff --git a/app/test/test_fib6.c b/app/test/test_fib6.c
index 7204047941..ecc7b588ce 100644
--- a/app/test/test_fib6.c
+++ b/app/test/test_fib6.c
@@ -31,6 +31,9 @@ static int32_t test_drift_compression(void);
 static int32_t test_drift_multilevel(void);
 static int32_t test_drift_stress(void);
 static int32_t test_drift_tight_pool(void);
+static int32_t test_sibling_branch(void);
+static int32_t test_sibling_tbl24(void);
+static int32_t test_sibling_route(void);
 static int32_t test_tbl8_install_peak(void);
 static int32_t test_tbl8_install_peak_dq(void);
 static int32_t test_tbl8_dq_modify(void);
@@ -1034,6 +1037,128 @@ test_drift_tight_pool(void)
 	return TEST_SUCCESS;
 }
 
+/*
+ * Two /48 siblings that differ in bit 41 sit below a /40 branch node and
+ * share the tbl8 groups for bits 25-32, 33-40 and 41-48: three in all. The
+ * second /48 must not reserve the /40 level again.
+ */
+static int32_t
+test_sibling_branch(void)
+{
+	struct rte_fib6_conf config = { 0 };
+	struct rte_fib6 *fib;
+	struct rte_ipv6_addr left = RTE_IPV6(0x2001, 0xdb8, 0xaa00, 0, 0, 0, 0, 0);
+	struct rte_ipv6_addr right = RTE_IPV6(0x2001, 0xdb8, 0xaa80, 0, 0, 0, 0, 0);
+	int ret;
+
+	config.max_routes = 16;
+	config.rib_ext_sz = 0;
+	config.default_nh = 0;
+	config.type = RTE_FIB6_TRIE;
+	config.trie.nh_sz = RTE_FIB6_TRIE_4B;
+	config.trie.num_tbl8 = 3;
+
+	fib = rte_fib6_create(__func__, SOCKET_ID_ANY, &config);
+	RTE_TEST_ASSERT(fib != NULL, "Failed to create FIB\n");
+
+	ret = rte_fib6_add(fib, &left, 48, 1);
+	RTE_TEST_ASSERT(ret == 0, "ADD left /48 failed (ret=%d)\n", ret);
+	ret = rte_fib6_add(fib, &right, 48, 2);
+	RTE_TEST_ASSERT(ret == 0,
+		"ADD right /48 spuriously failed (ret=%d)\n", ret);
+	ret = rte_fib6_delete(fib, &left, 48);
+	RTE_TEST_ASSERT(ret == 0, "DEL left /48 failed (ret=%d)\n", ret);
+	ret = rte_fib6_add(fib, &left, 48, 1);
+	RTE_TEST_ASSERT(ret == 0,
+		"Re-ADD left /48 spuriously failed (ret=%d)\n", ret);
+	ret = rte_fib6_delete(fib, &right, 48);
+	RTE_TEST_ASSERT(ret == 0, "DEL right /48 failed (ret=%d)\n", ret);
+	ret = rte_fib6_delete(fib, &left, 48);
+	RTE_TEST_ASSERT(ret == 0, "DEL left /48 failed (ret=%d)\n", ret);
+
+	rte_fib6_free(fib);
+	return TEST_SUCCESS;
+}
+
+/*
+ * Two /32 siblings that differ in bit 25 sit below a /24 branch node and
+ * share the one tbl8 group for bits 25-32.
+ */
+static int32_t
+test_sibling_tbl24(void)
+{
+	struct rte_fib6_conf config = { 0 };
+	struct rte_fib6 *fib;
+	struct rte_ipv6_addr left = RTE_IPV6(0x2001, 0x0d00, 0, 0, 0, 0, 0, 0);
+	struct rte_ipv6_addr right = RTE_IPV6(0x2001, 0x0d80, 0, 0, 0, 0, 0, 0);
+	int ret;
+
+	config.max_routes = 16;
+	config.rib_ext_sz = 0;
+	config.default_nh = 0;
+	config.type = RTE_FIB6_TRIE;
+	config.trie.nh_sz = RTE_FIB6_TRIE_4B;
+	config.trie.num_tbl8 = 1;
+
+	fib = rte_fib6_create(__func__, SOCKET_ID_ANY, &config);
+	RTE_TEST_ASSERT(fib != NULL, "Failed to create FIB\n");
+
+	ret = rte_fib6_add(fib, &left, 32, 1);
+	RTE_TEST_ASSERT(ret == 0, "ADD left /32 failed (ret=%d)\n", ret);
+	ret = rte_fib6_add(fib, &right, 32, 2);
+	RTE_TEST_ASSERT(ret == 0,
+		"ADD right /32 spuriously failed (ret=%d)\n", ret);
+	ret = rte_fib6_delete(fib, &left, 32);
+	RTE_TEST_ASSERT(ret == 0, "DEL left /32 failed (ret=%d)\n", ret);
+	ret = rte_fib6_delete(fib, &right, 32);
+	RTE_TEST_ASSERT(ret == 0, "DEL right /32 failed (ret=%d)\n", ret);
+
+	rte_fib6_free(fib);
+	return TEST_SUCCESS;
+}
+
+/*
+ * A /40 route with two /48 children that differ in bit 41: the children share
+ * the tbl8 group for bits 41-48 below the /40, three groups in all.
+ */
+static int32_t
+test_sibling_route(void)
+{
+	struct rte_fib6_conf config = { 0 };
+	struct rte_fib6 *fib;
+	struct rte_ipv6_addr parent = RTE_IPV6(0x2001, 0xdb8, 0xaa00, 0, 0, 0, 0, 0);
+	struct rte_ipv6_addr left = RTE_IPV6(0x2001, 0xdb8, 0xaa00, 0, 0, 0, 0, 0);
+	struct rte_ipv6_addr right = RTE_IPV6(0x2001, 0xdb8, 0xaa80, 0, 0, 0, 0, 0);
+	int ret;
+
+	config.max_routes = 16;
+	config.rib_ext_sz = 0;
+	config.default_nh = 0;
+	config.type = RTE_FIB6_TRIE;
+	config.trie.nh_sz = RTE_FIB6_TRIE_4B;
+	config.trie.num_tbl8 = 3;
+
+	fib = rte_fib6_create(__func__, SOCKET_ID_ANY, &config);
+	RTE_TEST_ASSERT(fib != NULL, "Failed to create FIB\n");
+
+	ret = rte_fib6_add(fib, &parent, 40, 1);
+	RTE_TEST_ASSERT(ret == 0, "ADD /40 failed (ret=%d)\n", ret);
+	ret = rte_fib6_add(fib, &left, 48, 2);
+	RTE_TEST_ASSERT(ret == 0, "ADD left /48 failed (ret=%d)\n", ret);
+	ret = rte_fib6_add(fib, &right, 48, 3);
+	RTE_TEST_ASSERT(ret == 0,
+		"ADD right /48 spuriously failed (ret=%d)\n", ret);
+	ret = rte_fib6_delete(fib, &left, 48);
+	RTE_TEST_ASSERT(ret == 0, "DEL left /48 failed (ret=%d)\n", ret);
+	ret = rte_fib6_delete(fib, &right, 48);
+	RTE_TEST_ASSERT(ret == 0, "DEL right /48 failed (ret=%d)\n", ret);
+	ret = rte_fib6_delete(fib, &parent, 40);
+	RTE_TEST_ASSERT(ret == 0, "DEL /40 failed (ret=%d)\n", ret);
+
+	rte_fib6_free(fib);
+	return TEST_SUCCESS;
+}
+
 /*
  * Byte-aligned prefixes must not take a temporary tbl8: a /32 fits a pool of
  * one, a /24 and a /16 still fit once the pool is full, and the /32 can be
@@ -1292,6 +1417,9 @@ static struct unit_test_suite fib6_fast_tests = {
 	TEST_CASE(test_drift_multilevel),
 	TEST_CASE(test_drift_stress),
 	TEST_CASE(test_drift_tight_pool),
+	TEST_CASE(test_sibling_branch),
+	TEST_CASE(test_sibling_tbl24),
+	TEST_CASE(test_sibling_route),
 	TEST_CASE(test_tbl8_install_peak),
 	TEST_CASE(test_tbl8_install_peak_dq),
 	TEST_CASE(test_tbl8_dq_modify),
diff --git a/lib/fib/trie.c b/lib/fib/trie.c
index 871bb923ab..bfc230f0f6 100644
--- a/lib/fib/trie.c
+++ b/lib/fib/trie.c
@@ -592,6 +592,13 @@ count_empty_levels(const struct rte_rib6_node *node)
 	parent = rte_rib6_get_parent(node);
 	if (parent != NULL) {
 		rte_rib6_get_depth(parent, &parent_depth);
+		/*
+		 * A sibling shares the first parent_depth bits and is longer,
+		 * so it already occupies the level at a byte-aligned parent
+		 * depth: count from the next one.
+		 */
+		if (rte_rib6_node_has_sibling(node))
+			parent_depth++;
 		parent_depth = RTE_MAX(parent_depth, 24);
 	}
 
diff --git a/lib/rib/rib6_internal.h b/lib/rib/rib6_internal.h
index 6d5218a08f..2b4b76abe9 100644
--- a/lib/rib/rib6_internal.h
+++ b/lib/rib/rib6_internal.h
@@ -15,6 +15,10 @@ __rte_internal
 bool
 rte_rib6_node_has_children(const struct rte_rib6_node *node);
 
+__rte_internal
+bool
+rte_rib6_node_has_sibling(const struct rte_rib6_node *node);
+
 __rte_internal
 struct rte_rib6_node *
 rte_rib6_get_parent(const struct rte_rib6_node *node);
diff --git a/lib/rib/rte_rib6.c b/lib/rib/rte_rib6.c
index 808aac79ce..847bd95319 100644
--- a/lib/rib/rte_rib6.c
+++ b/lib/rib/rte_rib6.c
@@ -432,6 +432,15 @@ rte_rib6_node_has_children(const struct rte_rib6_node *node)
 	return node->left != NULL || node->right != NULL;
 }
 
+RTE_EXPORT_INTERNAL_SYMBOL(rte_rib6_node_has_sibling)
+bool
+rte_rib6_node_has_sibling(const struct rte_rib6_node *node)
+{
+	const struct rte_rib6_node *parent = node->parent;
+
+	return parent != NULL && parent->left != NULL && parent->right != NULL;
+}
+
 RTE_EXPORT_INTERNAL_SYMBOL(rte_rib6_get_parent)
 struct rte_rib6_node *
 rte_rib6_get_parent(const struct rte_rib6_node *node)
-- 
2.34.1


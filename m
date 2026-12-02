Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE96606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjFmNgWT
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6990E402ED;
	Wed,  2 Dec 2026 18:14:06 +0100 (CET)
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com
 [209.85.160.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 43CB8402ED
 for <dev@dpdk.org>; Wed,  2 Dec 2026 18:14:05 +0100 (CET)
Received: by mail-qt1-f171.google.com with SMTP id
 d75a77b69052e-55d360ca878so112399391cf.2
 for <dev@dpdk.org>; Wed, 02 Dec 2026 09:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796231644; x=1796836444; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1O24hzWFoMfUMpj8Ww00GVyKLdG3zdKXmB6MGilsMi8=;
 b=cjFmNgWTaJHy9RFKVgwPzHk54jI+lVZTa8/4TDLb5//9VWI05Zl6b26qcyO2j4AzT5
 W/XbXcgg3t553xhOXVTk5v0mb568n4UEsXGFXdcRSd6UzUiffKo/RWbZhNCJ34lHveuv
 +I4CTEiszF19ggQcIO3FNH/yrvOgLLoNCHJ30gb0M7qfG1SskEALqIAq6YBRGKlO2ym5
 W9RlWFgKk95vfqsbxMatxFPkiaeqOGSCVr1crTL75GcaeIXKeMSYfkfzz4SyMLJUZeGe
 diTzl+PDO/H3369HRtLD6aWaJF8Qi04mZSSaRNbgX+rXLpXLXBgOM3mx5MEv7y9dGT7b
 HwmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796231644; x=1796836444;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1O24hzWFoMfUMpj8Ww00GVyKLdG3zdKXmB6MGilsMi8=;
 b=u67t9bN5PulLXAqDDmiRrsMBcHO3vkkDzNSJLlr3i+H8H94DtfG0ZzcS84+rjWX28A
 IpjU//WchyPgLZO9TiNREjMl2zdRI41CaSGsbvC8XJXOCM13iorqCm9KH3/glqbRsrBt
 CRE5jdyC5y09714/ZZoT71qNexV/fDt7S+vBKoYr1EdTLkgIS95vr96CUYhPbKnfSwv1
 rtAGeVD6+hwVyks/D+3eUFAq0QZZaIlhiRrfSr6Ji7Vj5ovhP0T2ar9Is55ZKngU0/Lv
 4pfronfF62Ph8yAPRh++6rGxVC9RGJaGf6JMwsLUOMC1MFOU0g19RlJ/3QF6f2JKbM0b
 JAmw==
X-Gm-Message-State: APuU4Z+AkB1R51yBeeyqCh+ynDyJr3klwUku6qQvzsLtkD5v+rh0wvxK
 /iVpLYcUBkXsZ538SHDok8Jt1yYeVtkiBeyFLaBKF4rNYYaUPPHqMdPgd9zAXDtG
X-Gm-Gg: AZFdTZfHCwAuCBNceUD1SSIU0jubelgwEJxh+pZ9F0PKc86D3HGwvIa6iS5GGrmuz8k
 HNNuOyTeAc7kIy97cf/EO1vEXnEZgPxAMrxvKdhM9D+gHuGh6OkUs3m/b18bI3D21nQp+xJJHMl
 W0eegCKc+7RuUIERezriHu57nCdq+oUvHIsfNujEe5T1vKhZL+EFb4mtjGwhEjAqQ+90kaeXdBy
 elBwGDVIks6izxMQoUSPnUPR0/iyEwtKUux5EQVNzniCn9CkPMUzK6NlrKpk04T6ggoCQaaKK4p
 j75CBZzeRDsclCTay5NHKxsx/fxNpFJqaGFK8ZMZY7Q3kjaCdiySL00PjBpGJki8Qjaty3T+pVY
 4XLqk3ywuNKYf7HVlyBhrJOSa834HO2vhS8TEGeFUXWHi1EXJWapdVp09DOS8tvqxa6HkWfqP0d
 30U9CRzKvRfzyLqPXfl2qYjXDMsGlNzc0EIP1jaR3ruF73Rd+5eK0+l+/+BwLje5ntqSoohDN/e
 D5Z9GHMmz4S0gHfCge5rCOKD2+lyyE06wFnCtuCOqzZi3mng7GhvV2ndnvGZOppAfBD4wrSBWcM
 EI8UxvGwDXJWKjZBI4GK6ordsqvSOpiuZsZzuWlIbG3egTuA8uzPK9y2Lw5C0Rtmqj5I7nFJhsr
 LBQWotu/fsXEAS3Qu2eliwfZQ5pLvC+InQGwuCNKZesKY0ABfUfEPY+SYZc3O1DUCBvpmc/c3zK
 ZHMGHUbiW9FAZFMFRstuTR
X-Received: by 2002:ac8:5753:0:b0:55d:2d44:9ae5 with SMTP id
 d75a77b69052e-55d76a6e9b5mr817280941cf.18.1796231643612; 
 Wed, 02 Dec 2026 09:14:03 -0800 (PST)
Received: from bos-lhvwah.bos01.corp.akamai.com
 (g2001-4878-8037-0700-526b-8dff-fef6-cfbf.deploy.static.akamaitechnologies.com.
 [2001:4878:8037:700:526b:8dff:fef6:cfbf])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d78807b5fsm337876201cf.6.2026.12.02.09.14.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 09:14:02 -0800 (PST)
From: Robert Sanford <rsanford2@gmail.com>
To: dev@dpdk.org
Cc: vladimir.medvedkin@intel.com, maxime@leroys.fr,
 Robert Sanford <rsanford@akamai.com>, stable@dpdk.org
Subject: [PATCH v2] fib6: fix tbl8 over-reservation for sibling prefixes
Date: Wed,  2 Dec 2026 12:13:35 -0500
Message-Id: <20261202171335.1251416-1-rsanford2@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201231324.722109-1-rsanford2@gmail.com>
References: <20261201231324.722109-1-rsanford2@gmail.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
Reviewed-by: Maxime Leroy <maxime@leroys.fr>
Tested-by: Maxime Leroy <maxime@leroys.fr>
---
v2:
- In each test, re-add the route set after the last DEL, so a DEL that
  frees fewer groups than ADD reserved makes the test fail.
- Note that the /40 and the left /48 share an address on purpose.

 app/test/test_fib6.c    | 149 ++++++++++++++++++++++++++++++++++++++++
 lib/fib/trie.c          |   7 ++
 lib/rib/rib6_internal.h |   4 ++
 lib/rib/rte_rib6.c      |   9 +++
 4 files changed, 169 insertions(+)

diff --git a/app/test/test_fib6.c b/app/test/test_fib6.c
index 7204047941..2a085e3231 100644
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
@@ -1034,6 +1037,149 @@ test_drift_tight_pool(void)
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
+	/* DEL must free every group ADD reserved: the set fits again. */
+	ret = rte_fib6_add(fib, &left, 48, 1);
+	RTE_TEST_ASSERT(ret == 0, "Re-ADD left /48 failed (ret=%d)\n", ret);
+	ret = rte_fib6_add(fib, &right, 48, 2);
+	RTE_TEST_ASSERT(ret == 0, "Re-ADD right /48 failed (ret=%d)\n", ret);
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
+	/* DEL must free every group ADD reserved: the set fits again. */
+	ret = rte_fib6_add(fib, &left, 32, 1);
+	RTE_TEST_ASSERT(ret == 0, "Re-ADD left /32 failed (ret=%d)\n", ret);
+	ret = rte_fib6_add(fib, &right, 32, 2);
+	RTE_TEST_ASSERT(ret == 0, "Re-ADD right /32 failed (ret=%d)\n", ret);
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
+	/* The /40 and the left /48 have the same address on purpose. */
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
+	/* DEL must free every group ADD reserved: the set fits again. */
+	ret = rte_fib6_add(fib, &parent, 40, 1);
+	RTE_TEST_ASSERT(ret == 0, "Re-ADD /40 failed (ret=%d)\n", ret);
+	ret = rte_fib6_add(fib, &left, 48, 2);
+	RTE_TEST_ASSERT(ret == 0, "Re-ADD left /48 failed (ret=%d)\n", ret);
+	ret = rte_fib6_add(fib, &right, 48, 3);
+	RTE_TEST_ASSERT(ret == 0, "Re-ADD right /48 failed (ret=%d)\n", ret);
+
+	rte_fib6_free(fib);
+	return TEST_SUCCESS;
+}
+
 /*
  * Byte-aligned prefixes must not take a temporary tbl8: a /32 fits a pool of
  * one, a /24 and a /16 still fit once the pool is full, and the /32 can be
@@ -1292,6 +1438,9 @@ static struct unit_test_suite fib6_fast_tests = {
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


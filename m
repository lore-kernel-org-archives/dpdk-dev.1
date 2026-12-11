Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E30606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sO9VPEu0
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3B3D842D27;
	Fri, 11 Dec 2026 19:30:29 +0100 (CET)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by mails.dpdk.org (Postfix) with ESMTPS id ECCB8427E2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:26 +0100 (CET)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8e0fb8ca55aso659060b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013825;
 x=1797618625; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1OADhHEQx/6P9d7wpE4xk47mMS3b8jmXu2V8aZya3fs=;
 b=sO9VPEu0hnY+BKPrYNlumjOe8Rm+4BarP7eRHDbvXW+CUON2C3ZQYzZI7aMGLe8oJo
 peZyiJiutdBC9BKgMscXhXzHsz8o2MALZCEj5JaYtDajucglm2DWu5LgGhhDyOoKMiI+
 euU//CAoxiAoqxTybHPvKVS9sUhwyEq+lBC6IXiNSJXlKlp26qkm4Z5lMmBuZBPTi8YP
 skqDkmtUpgBavWE9tTSmJ+XazR2G+U1vTHJwANCbmDcDXv/tivWdemb2x7k4XbakReze
 Xf/xnytWutrAo8LbiJiZjB58lQYxVdKk8KDas9/Pp7EK2A4kYPYXuguDZTnx8Tzr8duk
 tZXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013825; x=1797618625;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1OADhHEQx/6P9d7wpE4xk47mMS3b8jmXu2V8aZya3fs=;
 b=27iSxghferC6/QtthdTexgjvAqTjjes9AYYLEiHr9mSwobw21/sn6ejKLr+FHA9fsu
 /rTXTC7qg6ZJjRLv3lvej8hNafEH0X2Z+wbyiO6dftwKy1imZgxX219CpatjYrmGhoDr
 E+GdWWjDzZ2bb/ohpMtD4riHFg2utXOyDUlVgnaU8ZPS1n36cQfkdaSbAgWnE60CeR8s
 Wc/xcVtsZi9eImRG8BhVmQ3byDUb4StTeet0IJLKZ1h9IU2trd7H4vTkH/4Ys/EweELT
 FH/AX6WVt5y9DM916uOjYnfsobouapllLFVT7/09hx5ZqvPzDry0SKXwLtPkxBdcjqJY
 6xQQ==
X-Gm-Message-State: AB4q+uH/k438bs9WUUlriNWoUUT+fTHnXk/RH6W3lMn81R38FWgvsu79
 VEM5ihFhGRTfYDYshASw12KDiHIOst71ZpA6Krbkic+WYXBe/f1B7pkyBH9Nbvo0JKzDru53MLq
 iGdUXBiE=
X-Gm-Gg: AZFdTZfD+YZkvaz7T1A0Xj3IjegcRfcIGCJZYJXBcFSqJ1ANN6cEQKLdnGow+/lx5+Z
 6PJKiuqLpirdASWB1IHFvWbAyaU6C9SqUGluvB3dUWCt3ot8gVuERzxRveebddW5IPoXPf2apGt
 np7Y6S7rv9ra6xbp5vvXO5c8nzrHHcZsM/n7XRJ594/gLWen0udeSkaYgz461y3gg3NIJbWzrH7
 MkrTLa68Cu1QSdvK/9OplvX6/2wkkl4qiL7dEkCkPZUOm7W0bESNGNZ4OqLupWkK3KGKGy4rYRh
 2yqjLWbGakmuP8x5CQHBd7gyMwqn6p3ZqddTF6T0IoBDlCjpWPZoAqo97kIpdr2eRVSJMUFtr/P
 sI/8LN38GqSPcKFrj0ayQlGsVPe/jKNc6Im8Zjp+FTQtfcT0So9FQhtb12qaLL7Ea9q8SItZobN
 mVfbVlIzx4krecvEWBSe2dIXy/soD6CnKGkhVhdiM6puTNOpxYrBHJau4adS1KcAbxCN+g5FT1X
 yzljPwNfeEFbycIvT0B0npk6tAv5d3Hx1pxAoXoTO89Y1vbnNvTE+RUobvjDH5cZnQG+j8lMRTP
 QbTOI75uCOdc2xBy41hFjPrxu3y/yy896x/O/mGyQhfRnI+pICLRtYP6nXSPoauxL93B
X-Received: by 2002:a17:90a:dfcd:b0:3a8:495b:d64b with SMTP id
 98e67ed59e1d1-3b8ba1c2f94mr3024043a91.4.1797013825013; 
 Fri, 11 Dec 2026 10:30:25 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:24 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>
Subject: [PATCH 04/19] test: add basic unit tests for rte_flow
Date: Fri, 11 Dec 2026 10:28:32 -0800
Message-ID: <20261211183019.955767-5-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211183019.955767-1-stephen@networkplumber.org>
References: <20261211183019.955767-1-stephen@networkplumber.org>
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

The rte_flow API is not covered by any standalone test. Add basic
functional tests for it, exercising both the argument checks and the
life cycle of a rule from create through destroy and flush.

The tests are limited to basic functionality since that is what the
null PMD can exercise.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 app/test/meson.build                 |   1 +
 app/test/test_ethdev_flow_validate.c | 603 +++++++++++++++++++++++++++
 2 files changed, 604 insertions(+)
 create mode 100644 app/test/test_ethdev_flow_validate.c

diff --git a/app/test/meson.build b/app/test/meson.build
index 2f1cd817cd..ef39c477c7 100644
--- a/app/test/meson.build
+++ b/app/test/meson.build
@@ -78,6 +78,7 @@ source_file_deps = {
     'test_errno.c': [],
     'test_ethdev_api.c': ['ethdev'],
     'test_ethdev_flow_conv.c': ['ethdev'],
+    'test_ethdev_flow_validate.c': ['ethdev', 'bus_vdev', 'net_null'],
     'test_ethdev_link.c': ['ethdev'],
     'test_ethdev_module_eeprom.c': ['ethdev'],
     'test_event_crypto_adapter.c': ['cryptodev', 'eventdev', 'bus_vdev'],
diff --git a/app/test/test_ethdev_flow_validate.c b/app/test/test_ethdev_flow_validate.c
new file mode 100644
index 0000000000..5f7c9bf1dc
--- /dev/null
+++ b/app/test/test_ethdev_flow_validate.c
@@ -0,0 +1,603 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Stephen Hemminger
+ */
+
+#include <string.h>
+
+#include <rte_common.h>
+#include <rte_errno.h>
+#include <rte_ethdev.h>
+#include <rte_flow.h>
+#include <rte_bus_vdev.h>
+
+#include "test.h"
+
+/*
+ * The device independent parts of the flow API: the checks done before a
+ * rule reaches the driver, and what happens to a rule that passes them.
+ *
+ * Neither can be reached through testpmd. Its parser requires the trailing
+ * "end" token and only produces valid enum values, so a malformed rule is
+ * rejected as a syntax error before the library sees it, and no driver it
+ * can drive accepts a rule without hardware behind it.
+ *
+ * A port is needed whose driver supplies flow operations, otherwise
+ * rte_flow_ops_get() fails with ENOSYS before any check runs. The null
+ * driver provides them and accepts exactly one rule: a pattern and an
+ * action list holding nothing but VOID. That gives two usable sentinels.
+ * A rule built from VOID returns success only if it reached the driver,
+ * and any rule the driver cannot honour comes back as ENOTSUP, so an
+ * EINVAL can only have come from the library.
+ */
+
+#define NULL_VDEV_NAME "net_null_flow_validate"
+
+/* Guaranteed to be out of range of the item and action tables. */
+#define BOGUS_TYPE INT32_MAX
+
+static uint16_t test_port_id = RTE_MAX_ETHPORTS;
+
+static int
+testsuite_setup(void)
+{
+	int ret;
+
+	ret = rte_vdev_init(NULL_VDEV_NAME, NULL);
+	if (ret != 0) {
+		printf("failed to create %s: %s\n", NULL_VDEV_NAME,
+		       rte_strerror(-ret));
+		return TEST_SKIPPED;
+	}
+
+	ret = rte_eth_dev_get_port_by_name(NULL_VDEV_NAME, &test_port_id);
+	if (ret != 0) {
+		printf("failed to find port for %s\n", NULL_VDEV_NAME);
+		rte_vdev_uninit(NULL_VDEV_NAME);
+		return TEST_FAILED;
+	}
+
+	return TEST_SUCCESS;
+}
+
+static void
+testsuite_teardown(void)
+{
+	if (test_port_id != RTE_MAX_ETHPORTS)
+		rte_vdev_uninit(NULL_VDEV_NAME);
+	test_port_id = RTE_MAX_ETHPORTS;
+}
+
+/*
+ * A rule that is well formed and that the null driver accepts: it asks to
+ * match nothing and to do nothing. Used wherever a test needs one part of
+ * a rule to be beyond reproach while it varies another.
+ */
+static const struct rte_flow_attr good_attr = {
+	.ingress = 1,
+};
+
+static const struct rte_flow_item good_pattern[] = {
+	{ .type = RTE_FLOW_ITEM_TYPE_VOID },
+	{ .type = RTE_FLOW_ITEM_TYPE_END },
+};
+
+static const struct rte_flow_action good_actions[] = {
+	{ .type = RTE_FLOW_ACTION_TYPE_VOID },
+	{ .type = RTE_FLOW_ACTION_TYPE_END },
+};
+
+/* A rule the library accepts but the null driver has no way to honour. */
+static const struct rte_flow_item match_pattern[] = {
+	{ .type = RTE_FLOW_ITEM_TYPE_ETH },
+	{ .type = RTE_FLOW_ITEM_TYPE_END },
+};
+
+static const struct rte_flow_action drop_actions[] = {
+	{ .type = RTE_FLOW_ACTION_TYPE_DROP },
+	{ .type = RTE_FLOW_ACTION_TYPE_END },
+};
+
+/*
+ * Run one validation and check it was refused in the expected way.
+ *
+ * An ENOTSUP from the null driver means the rule passed the library checks
+ * and was handed down. Anything else was rejected by the library before the
+ * driver was called, which is what the error type then describes.
+ */
+static int
+check_validate(const char *what,
+	       const struct rte_flow_attr *attr,
+	       const struct rte_flow_item *pattern,
+	       const struct rte_flow_action *actions,
+	       int expected_errno,
+	       enum rte_flow_error_type expected_type)
+{
+	struct rte_flow_error error;
+	int ret;
+
+	/* Poisoned so that a stale type is not mistaken for a real one. */
+	memset(&error, 0x11, sizeof(error));
+
+	ret = rte_flow_validate(test_port_id, attr, pattern, actions, &error);
+
+	TEST_ASSERT(ret == -expected_errno,
+		    "%s: expected %d (%s), got %d (%s)", what,
+		    -expected_errno, rte_strerror(expected_errno),
+		    ret, rte_strerror(rte_errno));
+	TEST_ASSERT(rte_errno == expected_errno,
+		    "%s: rte_errno is %d, expected %d", what,
+		    rte_errno, expected_errno);
+	TEST_ASSERT(error.type == expected_type,
+		    "%s: error type is %d, expected %d", what,
+		    error.type, expected_type);
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * Reached the driver, which then refused it because the null device cannot
+ * match or act on traffic. The error type says which part it objected to,
+ * and that it is not one of the library's own types confirms the rule was
+ * passed down rather than stopped on the way.
+ */
+static int
+check_passed_down(const char *what,
+		  const struct rte_flow_attr *attr,
+		  const struct rte_flow_item *pattern,
+		  const struct rte_flow_action *actions,
+		  enum rte_flow_error_type expected_type)
+{
+	return check_validate(what, attr, pattern, actions, ENOTSUP,
+			      expected_type);
+}
+
+/*
+ * A rule the whole stack agrees to: the library checks pass and the null
+ * driver accepts it. The error structure must be left alone on success.
+ */
+static int
+check_accepted(const char *what,
+	       const struct rte_flow_attr *attr,
+	       const struct rte_flow_item *pattern,
+	       const struct rte_flow_action *actions)
+{
+	struct rte_flow_error error;
+	int ret;
+
+	memset(&error, 0x11, sizeof(error));
+
+	ret = rte_flow_validate(test_port_id, attr, pattern, actions, &error);
+
+	TEST_ASSERT(ret == 0, "%s: expected success, got %d (%s): %s", what,
+		    ret, rte_strerror(rte_errno),
+		    error.message != NULL ? error.message : "no message");
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * rte_flow_create() does the same checks before calling the driver. Only
+ * rules which the library rejects are passed here; the rule the driver
+ * accepts is covered separately, since it returns a handle to release.
+ */
+static int
+check_create(const char *what,
+	     const struct rte_flow_attr *attr,
+	     const struct rte_flow_item *pattern,
+	     const struct rte_flow_action *actions,
+	     int expected_errno,
+	     enum rte_flow_error_type expected_type)
+{
+	struct rte_flow_error error;
+	struct rte_flow *flow;
+
+	memset(&error, 0x11, sizeof(error));
+
+	flow = rte_flow_create(test_port_id, attr, pattern, actions, &error);
+
+	TEST_ASSERT(flow == NULL, "%s: rule was unexpectedly created", what);
+	TEST_ASSERT(rte_errno == expected_errno,
+		    "%s: rte_errno is %d (%s), expected %d (%s)", what,
+		    rte_errno, rte_strerror(rte_errno),
+		    expected_errno, rte_strerror(expected_errno));
+	TEST_ASSERT(error.type == expected_type,
+		    "%s: error type is %d, expected %d", what,
+		    error.type, expected_type);
+
+	return TEST_SUCCESS;
+}
+
+static int
+test_flow_create_checks(void)
+{
+	static const struct rte_flow_attr no_dir = { 0 };
+	struct rte_flow_item bogus_pattern[] = {
+		{ .type = (enum rte_flow_item_type)BOGUS_TYPE },
+		{ .type = RTE_FLOW_ITEM_TYPE_END },
+	};
+	struct rte_flow_attr reserved = { .ingress = 1, .reserved = 1 };
+
+	/* A rule the driver will not honour still reaches it. */
+	TEST_ASSERT_SUCCESS(check_create("drop action", &good_attr,
+			good_pattern, drop_actions, ENOTSUP,
+			RTE_FLOW_ERROR_TYPE_ACTION), "");
+
+	TEST_ASSERT_SUCCESS(check_create("NULL attr", NULL, good_pattern,
+			good_actions, EINVAL, RTE_FLOW_ERROR_TYPE_ATTR), "");
+	TEST_ASSERT_SUCCESS(check_create("NULL pattern", &good_attr, NULL,
+			good_actions, EINVAL,
+			RTE_FLOW_ERROR_TYPE_ITEM_NUM), "");
+	TEST_ASSERT_SUCCESS(check_create("NULL actions", &good_attr,
+			good_pattern, NULL, EINVAL,
+			RTE_FLOW_ERROR_TYPE_ACTION_NUM), "");
+	TEST_ASSERT_SUCCESS(check_create("no direction", &no_dir,
+			good_pattern, good_actions, EINVAL,
+			RTE_FLOW_ERROR_TYPE_ATTR), "");
+	TEST_ASSERT_SUCCESS(check_create("reserved set", &reserved,
+			good_pattern, good_actions, EINVAL,
+			RTE_FLOW_ERROR_TYPE_ATTR), "");
+	TEST_ASSERT_SUCCESS(check_create("unknown item", &good_attr,
+			bogus_pattern, good_actions, ENOTSUP,
+			RTE_FLOW_ERROR_TYPE_ITEM), "");
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * rte_flow_actions_update() takes an action list from the application too,
+ * and checks it the same way. The flow handle is passed straight to the
+ * driver, so a NULL one is harmless here: the null driver has no
+ * actions_update operation, so a list which passes the checks ends up as
+ * ENOSYS.
+ */
+static int
+check_actions_update(const char *what,
+		     const struct rte_flow_action *actions,
+		     int expected_errno,
+		     enum rte_flow_error_type expected_type)
+{
+	struct rte_flow_error error;
+	int ret;
+
+	memset(&error, 0x11, sizeof(error));
+
+	ret = rte_flow_actions_update(test_port_id, NULL, actions, &error);
+
+	TEST_ASSERT(ret == -expected_errno,
+		    "%s: expected %d (%s), got %d (%s)", what,
+		    -expected_errno, rte_strerror(expected_errno),
+		    ret, rte_strerror(rte_errno));
+	TEST_ASSERT(error.type == expected_type,
+		    "%s: error type is %d, expected %d", what,
+		    error.type, expected_type);
+
+	return TEST_SUCCESS;
+}
+
+static int
+test_flow_actions_update_checks(void)
+{
+	struct rte_flow_action unterminated[RTE_FLOW_MAX_ACTION + 1] = { 0 };
+	struct rte_flow_action bogus[] = {
+		{ .type = (enum rte_flow_action_type)BOGUS_TYPE },
+		{ .type = RTE_FLOW_ACTION_TYPE_END },
+	};
+	unsigned int i;
+
+	/* A well formed list reaches the driver, which has no update op. */
+	TEST_ASSERT_SUCCESS(check_actions_update("valid actions", good_actions,
+			ENOSYS, RTE_FLOW_ERROR_TYPE_UNSPECIFIED), "");
+
+	TEST_ASSERT_SUCCESS(check_actions_update("NULL actions", NULL,
+			EINVAL, RTE_FLOW_ERROR_TYPE_ACTION_NUM), "");
+
+	TEST_ASSERT_SUCCESS(check_actions_update("unknown action", bogus,
+			ENOTSUP, RTE_FLOW_ERROR_TYPE_ACTION), "");
+
+	for (i = 0; i < RTE_DIM(unterminated); i++)
+		unterminated[i].type = RTE_FLOW_ACTION_TYPE_VOID;
+	TEST_ASSERT_SUCCESS(check_actions_update("no END", unterminated,
+			EINVAL, RTE_FLOW_ERROR_TYPE_ACTION_NUM), "");
+
+	return TEST_SUCCESS;
+}
+
+static int
+test_flow_validate_good(void)
+{
+	/* The no-op rule is accepted all the way through the driver. */
+	TEST_ASSERT_SUCCESS(check_accepted("no-op rule", &good_attr,
+			good_pattern, good_actions), "");
+
+	/*
+	 * A rule the library is happy with but the driver cannot honour. The
+	 * error points at the offending item or action, which only the driver
+	 * is in a position to name.
+	 */
+	TEST_ASSERT_SUCCESS(check_passed_down("match pattern", &good_attr,
+			match_pattern, good_actions,
+			RTE_FLOW_ERROR_TYPE_ITEM), "");
+	TEST_ASSERT_SUCCESS(check_passed_down("drop action", &good_attr,
+			good_pattern, drop_actions,
+			RTE_FLOW_ERROR_TYPE_ACTION), "");
+
+	return TEST_SUCCESS;
+}
+
+static int
+test_flow_validate_missing_args(void)
+{
+	TEST_ASSERT_SUCCESS(check_validate("NULL attr", NULL, good_pattern,
+			good_actions, EINVAL, RTE_FLOW_ERROR_TYPE_ATTR), "");
+
+	TEST_ASSERT_SUCCESS(check_validate("NULL pattern", &good_attr, NULL,
+			good_actions, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_NUM), "");
+
+	TEST_ASSERT_SUCCESS(check_validate("NULL actions", &good_attr,
+			good_pattern, NULL, EINVAL,
+			RTE_FLOW_ERROR_TYPE_ACTION_NUM), "");
+
+	return TEST_SUCCESS;
+}
+
+static int
+test_flow_validate_direction(void)
+{
+	static const struct rte_flow_attr no_dir = { 0 };
+	static const struct rte_flow_attr egress = { .egress = 1 };
+	static const struct rte_flow_attr transfer = { .transfer = 1 };
+	static const struct rte_flow_attr both = {
+		.ingress = 1, .egress = 1,
+	};
+	static const struct rte_flow_attr transfer_ingress = {
+		.transfer = 1, .ingress = 1,
+	};
+	static const struct rte_flow_attr transfer_egress = {
+		.transfer = 1, .egress = 1,
+	};
+
+	TEST_ASSERT_SUCCESS(check_validate("no direction", &no_dir,
+			good_pattern, good_actions, EINVAL,
+			RTE_FLOW_ERROR_TYPE_ATTR), "");
+
+	/* Egress only, and both directions at once, are accepted. */
+	TEST_ASSERT_SUCCESS(check_accepted("egress", &egress, good_pattern,
+			good_actions), "");
+	TEST_ASSERT_SUCCESS(check_accepted("ingress and egress", &both,
+			good_pattern, good_actions), "");
+
+	/*
+	 * A transfer rule needs no direction, and must not carry one. The
+	 * library lets it through; the null driver has no switch domain to
+	 * apply it to, so it is the driver that objects.
+	 */
+	TEST_ASSERT_SUCCESS(check_passed_down("transfer", &transfer,
+			good_pattern, good_actions,
+			RTE_FLOW_ERROR_TYPE_ATTR_TRANSFER), "");
+	TEST_ASSERT_SUCCESS(check_validate("transfer with ingress",
+			&transfer_ingress, good_pattern, good_actions, EINVAL,
+			RTE_FLOW_ERROR_TYPE_ATTR), "");
+	TEST_ASSERT_SUCCESS(check_validate("transfer with egress",
+			&transfer_egress, good_pattern, good_actions, EINVAL,
+			RTE_FLOW_ERROR_TYPE_ATTR), "");
+
+	return TEST_SUCCESS;
+}
+
+static int
+test_flow_validate_reserved(void)
+{
+	struct rte_flow_attr attr;
+
+	/* Reserved bits must be rejected whatever else the rule asks for. */
+	memset(&attr, 0, sizeof(attr));
+	attr.ingress = 1;
+	attr.reserved = 1;
+	TEST_ASSERT_SUCCESS(check_validate("reserved with ingress", &attr,
+			good_pattern, good_actions, EINVAL,
+			RTE_FLOW_ERROR_TYPE_ATTR), "");
+
+	memset(&attr, 0, sizeof(attr));
+	attr.transfer = 1;
+	attr.reserved = 1;
+	TEST_ASSERT_SUCCESS(check_validate("reserved with transfer", &attr,
+			good_pattern, good_actions, EINVAL,
+			RTE_FLOW_ERROR_TYPE_ATTR), "");
+
+	return TEST_SUCCESS;
+}
+
+static int
+test_flow_validate_unknown_type(void)
+{
+	struct rte_flow_item pattern[] = {
+		{ .type = (enum rte_flow_item_type)BOGUS_TYPE },
+		{ .type = RTE_FLOW_ITEM_TYPE_END },
+	};
+	struct rte_flow_action actions[] = {
+		{ .type = (enum rte_flow_action_type)BOGUS_TYPE },
+		{ .type = RTE_FLOW_ACTION_TYPE_END },
+	};
+
+	TEST_ASSERT_SUCCESS(check_validate("unknown item", &good_attr, pattern,
+			good_actions, ENOTSUP, RTE_FLOW_ERROR_TYPE_ITEM), "");
+
+	TEST_ASSERT_SUCCESS(check_validate("unknown action", &good_attr,
+			good_pattern, actions, ENOTSUP,
+			RTE_FLOW_ERROR_TYPE_ACTION), "");
+
+	return TEST_SUCCESS;
+}
+
+static int
+test_flow_validate_private_type(void)
+{
+	/* Negative types belong to the driver and must be passed through. */
+	struct rte_flow_item pattern[] = {
+		{ .type = (enum rte_flow_item_type)-1 },
+		{ .type = RTE_FLOW_ITEM_TYPE_END },
+	};
+	struct rte_flow_action actions[] = {
+		{ .type = (enum rte_flow_action_type)-1 },
+		{ .type = RTE_FLOW_ACTION_TYPE_END },
+	};
+
+	TEST_ASSERT_SUCCESS(check_passed_down("private item", &good_attr,
+			pattern, good_actions,
+			RTE_FLOW_ERROR_TYPE_ITEM), "");
+
+	TEST_ASSERT_SUCCESS(check_passed_down("private action", &good_attr,
+			good_pattern, actions,
+			RTE_FLOW_ERROR_TYPE_ACTION), "");
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * A list of exactly the limit, counting the END element, is still valid.
+ * One element longer has no END within reach and must be rejected.
+ */
+static int
+test_flow_validate_pattern_limit(void)
+{
+	struct rte_flow_item pattern[RTE_FLOW_MAX_PATTERN + 1] = { 0 };
+	unsigned int i;
+
+	for (i = 0; i < RTE_DIM(pattern); i++)
+		pattern[i].type = RTE_FLOW_ITEM_TYPE_VOID;
+
+	pattern[RTE_FLOW_MAX_PATTERN - 1].type = RTE_FLOW_ITEM_TYPE_END;
+	TEST_ASSERT_SUCCESS(check_accepted("pattern at limit", &good_attr,
+			pattern, good_actions), "");
+
+	pattern[RTE_FLOW_MAX_PATTERN - 1].type = RTE_FLOW_ITEM_TYPE_VOID;
+	pattern[RTE_FLOW_MAX_PATTERN].type = RTE_FLOW_ITEM_TYPE_END;
+	TEST_ASSERT_SUCCESS(check_validate("pattern past limit", &good_attr,
+			pattern, good_actions, EINVAL,
+			RTE_FLOW_ERROR_TYPE_ITEM_NUM), "");
+
+	return TEST_SUCCESS;
+}
+
+static int
+test_flow_validate_action_limit(void)
+{
+	struct rte_flow_action actions[RTE_FLOW_MAX_ACTION + 1] = { 0 };
+	unsigned int i;
+
+	for (i = 0; i < RTE_DIM(actions); i++)
+		actions[i].type = RTE_FLOW_ACTION_TYPE_VOID;
+
+	actions[RTE_FLOW_MAX_ACTION - 1].type = RTE_FLOW_ACTION_TYPE_END;
+	TEST_ASSERT_SUCCESS(check_accepted("actions at limit", &good_attr,
+			good_pattern, actions), "");
+
+	actions[RTE_FLOW_MAX_ACTION - 1].type = RTE_FLOW_ACTION_TYPE_VOID;
+	actions[RTE_FLOW_MAX_ACTION].type = RTE_FLOW_ACTION_TYPE_END;
+	TEST_ASSERT_SUCCESS(check_validate("actions past limit", &good_attr,
+			good_pattern, actions, EINVAL,
+			RTE_FLOW_ERROR_TYPE_ACTION_NUM), "");
+
+	return TEST_SUCCESS;
+}
+
+/*
+ * The accepted rule goes through the whole lifecycle. This is the only path
+ * that reaches the driver's create, destroy and flush operations, and so the
+ * only one where the library's handling of a successful rule is exercised.
+ */
+static int
+test_flow_rule_lifecycle(void)
+{
+	struct rte_flow_error error;
+	struct rte_flow *flow, *flow2;
+	int ret;
+
+	memset(&error, 0x11, sizeof(error));
+	flow = rte_flow_create(test_port_id, &good_attr, good_pattern,
+			       good_actions, &error);
+	TEST_ASSERT(flow != NULL, "create failed: %s (%s)",
+		    rte_strerror(rte_errno),
+		    error.message != NULL ? error.message : "no message");
+
+	memset(&error, 0x11, sizeof(error));
+	ret = rte_flow_destroy(test_port_id, flow, &error);
+	TEST_ASSERT(ret == 0, "destroy failed: %d (%s)", ret,
+		    rte_strerror(rte_errno));
+
+	/* A handle which was already destroyed is no longer known. */
+	memset(&error, 0x11, sizeof(error));
+	ret = rte_flow_destroy(test_port_id, flow, &error);
+	TEST_ASSERT(ret == -EINVAL, "destroy of stale handle returned %d", ret);
+	TEST_ASSERT(error.type == RTE_FLOW_ERROR_TYPE_HANDLE,
+		    "stale handle error type is %d, expected %d", error.type,
+		    RTE_FLOW_ERROR_TYPE_HANDLE);
+
+	/* Flush releases what is left behind. */
+	flow = rte_flow_create(test_port_id, &good_attr, good_pattern,
+			       good_actions, &error);
+	TEST_ASSERT(flow != NULL, "create failed: %s",
+		    rte_strerror(rte_errno));
+	flow2 = rte_flow_create(test_port_id, &good_attr, good_pattern,
+				good_actions, &error);
+	TEST_ASSERT(flow2 != NULL, "second create failed: %s",
+		    rte_strerror(rte_errno));
+	TEST_ASSERT(flow2 != flow, "two rules got the same handle");
+
+	memset(&error, 0x11, sizeof(error));
+	ret = rte_flow_flush(test_port_id, &error);
+	TEST_ASSERT(ret == 0, "flush failed: %d (%s)", ret,
+		    rte_strerror(rte_errno));
+
+	/* Flushing again with nothing left must still succeed. */
+	ret = rte_flow_flush(test_port_id, &error);
+	TEST_ASSERT(ret == 0, "flush of empty list failed: %d", ret);
+
+	return TEST_SUCCESS;
+}
+
+/* A bad port must be reported as such, not as a bad rule. */
+static int
+test_flow_validate_bad_port(void)
+{
+	struct rte_flow_error error;
+	int ret;
+
+	memset(&error, 0x11, sizeof(error));
+	ret = rte_flow_validate(RTE_MAX_ETHPORTS, NULL, NULL, NULL, &error);
+
+	TEST_ASSERT(ret == -ENODEV, "expected ENODEV, got %d (%s)",
+		    ret, rte_strerror(rte_errno));
+
+	return TEST_SUCCESS;
+}
+
+static struct unit_test_suite flow_validate_testsuite = {
+	.suite_name = "flow validate",
+	.setup = testsuite_setup,
+	.teardown = testsuite_teardown,
+	.unit_test_cases = {
+		TEST_CASE(test_flow_validate_good),
+		TEST_CASE(test_flow_validate_missing_args),
+		TEST_CASE(test_flow_validate_direction),
+		TEST_CASE(test_flow_validate_reserved),
+		TEST_CASE(test_flow_validate_unknown_type),
+		TEST_CASE(test_flow_validate_private_type),
+		TEST_CASE(test_flow_validate_pattern_limit),
+		TEST_CASE(test_flow_validate_action_limit),
+		TEST_CASE(test_flow_rule_lifecycle),
+		TEST_CASE(test_flow_validate_bad_port),
+		TEST_CASE(test_flow_create_checks),
+		TEST_CASE(test_flow_actions_update_checks),
+		TEST_CASES_END()
+	}
+};
+
+static int
+test_flow_validate(void)
+{
+	return unit_test_suite_runner(&flow_validate_testsuite);
+}
+
+REGISTER_FAST_TEST(ethdev_flow_validate_autotest, NOHUGE_OK, ASAN_OK,
+		   test_flow_validate);
-- 
2.53.0


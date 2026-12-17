Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C835606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bYJmTGQi
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D7FB74068A;
	Thu, 17 Dec 2026 21:28:57 +0100 (CET)
Received: from mail-pf1-x431.google.com (mail-pf1-x431.google.com
 [IPv6:2607:f8b0:4864:20::431])
 by mails.dpdk.org (Postfix) with ESMTPS id B806440639
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:28:54 +0100 (CET)
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8e1e3569cf9so519343b3a.1
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539333;
 x=1798144133; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x2MfGw3xSOkFacHoqnrn3XUYOb9n1aBYZMoCZHuyLcA=;
 b=bYJmTGQi5nHxX3m0MDTltRzcGIMzXqn5R7VT8tNhn/UgYH+VhThl38Uyk3FlYYYKYj
 cH28z0NtPSSuUDiWxM9p3asJ0KBOrulIyYqpcgNy6eExKyj6aQu49l0oJ8deZ4TeBH3M
 uc+F8xlFxHRiXD0Cruf0xygZGV1RQ9Qq2W2Ix184FBD94CSomNHsDnNHlXl4fzo0MRoI
 CPbMotK5oCKHQJKLcGvRLKJIBI7rX7K564vS0Kj8ZsoG7M+5K7JsXNEz+lEK96MA5gzR
 Qj03Q5UM0zKOUqx5Ssngf+dFANZ9zgtS4hGvCOsbEGQqxS4kSMD2ZuCxjYBqhm+kn7e6
 6C9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539333; x=1798144133;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=x2MfGw3xSOkFacHoqnrn3XUYOb9n1aBYZMoCZHuyLcA=;
 b=lAxsLuQsptw4ErW75Cw36PUQb8dq319MzVMwwu3LO5tGWhcP1c25rOsQyw372u4/iB
 +3S81MJVwHfnm8xU+e4ZDi1mioFeZpoHrZteR9jx/mrs6/PmM0cXvS0sxm5e1W5BXFuI
 wHSM2Fch/u6inPRWWeIiRSz87f4KsuVXulLNWDWzbHTCHn44r5opZ+ROaBnJw/ea4QGn
 Nqn2FCqIIP/5dUr96FfHt/QhjSoDYk/av5j9tl6Bw4pdAGsbz2LkAQw2VxiXe4B+2iBK
 mhgh3EAkpKYfWCXHVATV2Djc/p4382pGOyNLiiLeItVUONcgBSPPiUqoK3Jr7CvCK7pv
 8zZA==
X-Gm-Message-State: AB4q+uEGtPrIxL+JDumFCnJSnq9Arfg31Jed5wzIIrS72/kIQ0bxVGr8
 PeAzJN6Z7+SxYm8P01s1zM67W+MeVv+HdTlH15jjUpGpy46yT7CtJarU6ZdnpeaClsPosN5CiK2
 yi9Sv+V8=
X-Gm-Gg: AZFdTZc6dM/bd7yfTGCTKtUGZlIkj9jkkGTVSYVZChP37nLFqc/+xYDdAYzjTBOF4y6
 7jeuahiGcRB9xkjg8A1ZqCt2e9kJubXLcUX91Zk1jT8xo7AjIJBGLOk4QbdUHicxziwZMrJHkPn
 ZT01IXVuJsZTf75C7fVXoxS4xzNugDnUwL7MEkbvb74SoJQ10ynYfgwV+RbFQh90Fq1DY14TlbJ
 FsgX9oHg/DBhx+pmEJHqQ/t6JgwMWatA8Kmv9ckO6EVVF6N7BnLFKgmnc4c4PbpzkX4c1nLDDjz
 uZ5ogiV2xAi6UzGieiRYRMFykYMeqtZrIiKMv/VSAqKKjT1xeN6j85R2Ht3j6TPJJHjoSCnYc1P
 hJ7yewlw6/zhvsFx6jwefzTz3TAB3VEJ1CwF/lslBzBgNai7rEqmdVDk1YQhwbTrMXeKmiKxXNu
 G2chFQWi+6/nQVH5CcOWy8WeIIw3RcSBlYppa82Y0GTINkMZIrGBzzklesKhyaSeINy+sl8ylwU
 YOaGmRz648Odd8le737plVtyXYIpewrkS0GP7Wy42Nfo9xqs1TfeZaWIQ0s3FEjfY6m1aZy0VbE
 JKg934ClJ4jKHjj3mRx/G9h9PV2tMhQ5JDYVLz1Yim8UKZn5pMpWwwm7Sbdqzaaq4BugB184QSz
 5+ZcqjBP9+VL8kNc=
X-Received: by 2002:a05:6a00:23c9:b0:8e2:eb33:2654 with SMTP id
 d2e1a72fcca58-8f21091c1afmr2358514b3a.23.1797539333146; 
 Thu, 17 Dec 2026 12:28:53 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.28.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:28:52 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Tetsuya Mukawa <mtetsuyah@gmail.com>
Subject: [PATCH v2 06/22] net/null: add flow operations
Date: Thu, 17 Dec 2026 12:27:18 -0800
Message-ID: <20261217202845.1535754-7-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217202845.1535754-1-stephen@networkplumber.org>
References: <20261211183019.955767-1-stephen@networkplumber.org>
 <20261217202845.1535754-1-stephen@networkplumber.org>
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

For testing rte_flow it is useful to have a PMD that will be
always available that can be used to exercise the API.
The null PMD is the natural choice for this.

Although it doesn't really do any flow operations it is possible
to implement some basic operations like validate, create, destroy
and flush operations. Then accept a nop style rule that contains
nothing but VOID. This allows testing flow life cycle
and argument error paths.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 doc/guides/nics/null.rst               |   3 +
 doc/guides/rel_notes/release_27_03.rst |   6 +
 drivers/net/null/rte_eth_null.c        | 149 ++++++++++++++++++++++++-
 3 files changed, 157 insertions(+), 1 deletion(-)

diff --git a/doc/guides/nics/null.rst b/doc/guides/nics/null.rst
index c0e3199102..996e70473c 100644
--- a/doc/guides/nics/null.rst
+++ b/doc/guides/nics/null.rst
@@ -8,6 +8,9 @@ NULL PMD is a simple virtual driver mainly for testing. It always returns succes
 
 On Rx it returns requested number of empty packets (all zero). On Tx it just frees all sent packets.
 
+The driver implements the rte_flow validate, create, destroy and flush operations.
+Only rules whose pattern and actions are all ``VOID`` are accepted.
+
 
 Usage
 -----
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index 04b33ad281..749b69f88a 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,12 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Added rte_flow support to null PMD.**
+
+  The null PMD now implements the flow validate, create, destroy and flush
+  operations. Rules containing only ``VOID`` items and actions are accepted.
+  This gives the rte_flow unit tests a device that is always available.
+
 
 Removed Items
 -------------
diff --git a/drivers/net/null/rte_eth_null.c b/drivers/net/null/rte_eth_null.c
index a2f70fee79..b90fd15bde 100644
--- a/drivers/net/null/rte_eth_null.c
+++ b/drivers/net/null/rte_eth_null.c
@@ -4,6 +4,7 @@
  */
 
 #include <stdlib.h>
+#include <sys/queue.h>
 
 #include <rte_mbuf.h>
 #include <ethdev_driver.h>
@@ -12,6 +13,7 @@
 #include <rte_memcpy.h>
 #include <bus_vdev_driver.h>
 #include <rte_kvargs.h>
+#include <rte_flow_driver.h>
 #include <rte_spinlock.h>
 
 #define ETH_NULL_PACKET_SIZE_ARG	"size"
@@ -31,6 +33,13 @@ static const char *valid_arguments[] = {
 
 struct pmd_internals;
 
+/* Dummy handle returned on flow create */
+struct null_flow {
+	TAILQ_ENTRY(null_flow) next;
+};
+
+TAILQ_HEAD(null_flow_list, null_flow);
+
 struct null_queue {
 	struct pmd_internals *internals;
 
@@ -70,6 +79,14 @@ struct pmd_internals {
 			RTE_ETH_RETA_GROUP_SIZE];
 
 	uint8_t rss_key[40];                /**< 40-byte hash key. */
+
+	/*
+	 * Accepted flow rules. Serialized by the ethdev flow_ops_mutex
+	 * since this driver does not set RTE_ETH_DEV_FLOW_OPS_THREAD_SAFE.
+	 * Also walked by dev_close() which the application must already
+	 * serialize against flow calls.
+	 */
+	struct null_flow_list flow_list;
 };
 static struct rte_eth_link pmd_link = {
 	.link_speed = RTE_ETH_SPEED_NUM_10G,
@@ -496,6 +513,123 @@ eth_mac_address_set(__rte_unused struct rte_eth_dev *dev,
 	return 0;
 }
 
+/*
+ * Only accept empty rules for testing.
+ */
+static int
+eth_flow_parse(const struct rte_flow_attr *attr,
+	       const struct rte_flow_item pattern[],
+	       const struct rte_flow_action actions[],
+	       struct rte_flow_error *error)
+{
+	const struct rte_flow_action *action;
+	const struct rte_flow_item *item;
+
+	if (attr->transfer)
+		return rte_flow_error_set(error, ENOTSUP,
+					  RTE_FLOW_ERROR_TYPE_ATTR_TRANSFER, attr,
+					  "transfer is not supported");
+
+	for (item = pattern; item->type != RTE_FLOW_ITEM_TYPE_END; item++) {
+		if (item->type != RTE_FLOW_ITEM_TYPE_VOID)
+			return rte_flow_error_set(error, ENOTSUP,
+						  RTE_FLOW_ERROR_TYPE_ITEM, item,
+						  "null device cannot match traffic");
+	}
+
+	for (action = actions; action->type != RTE_FLOW_ACTION_TYPE_END; action++) {
+		if (action->type != RTE_FLOW_ACTION_TYPE_VOID)
+			return rte_flow_error_set(error, ENOTSUP,
+						  RTE_FLOW_ERROR_TYPE_ACTION, action,
+						  "null device cannot act on traffic");
+	}
+
+	return 0;
+}
+
+static int
+eth_flow_validate(struct rte_eth_dev *dev __rte_unused,
+		  const struct rte_flow_attr *attr,
+		  const struct rte_flow_item pattern[],
+		  const struct rte_flow_action actions[],
+		  struct rte_flow_error *error)
+{
+	return eth_flow_parse(attr, pattern, actions, error);
+}
+
+static struct rte_flow *
+eth_flow_create(struct rte_eth_dev *dev,
+		const struct rte_flow_attr *attr,
+		const struct rte_flow_item pattern[],
+		const struct rte_flow_action actions[],
+		struct rte_flow_error *error)
+{
+	struct pmd_internals *internals = dev->data->dev_private;
+	struct null_flow *rule;
+
+	if (eth_flow_parse(attr, pattern, actions, error) != 0)
+		return NULL;
+
+	rule = rte_zmalloc_socket(NULL, sizeof(*rule), 0, dev->data->numa_node);
+	if (rule == NULL) {
+		rte_flow_error_set(error, ENOMEM,
+				   RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
+				   "cannot allocate flow rule");
+		return NULL;
+	}
+
+	TAILQ_INSERT_TAIL(&internals->flow_list, rule, next);
+
+	return (struct rte_flow *)rule;
+}
+
+static int
+eth_flow_destroy(struct rte_eth_dev *dev, struct rte_flow *flow,
+		 struct rte_flow_error *error)
+{
+	struct pmd_internals *internals = dev->data->dev_private;
+	struct null_flow *rule;
+
+	TAILQ_FOREACH(rule, &internals->flow_list, next) {
+		if (rule == (struct null_flow *)flow) {
+			TAILQ_REMOVE(&internals->flow_list, rule, next);
+			rte_free(rule);
+			return 0;
+		}
+	}
+
+	return rte_flow_error_set(error, EINVAL,
+				  RTE_FLOW_ERROR_TYPE_HANDLE, flow,
+				  "unknown flow rule");
+}
+
+static void
+eth_flow_free_all(struct pmd_internals *internals)
+{
+	struct null_flow *rule;
+
+	while ((rule = TAILQ_FIRST(&internals->flow_list)) != NULL) {
+		TAILQ_REMOVE(&internals->flow_list, rule, next);
+		rte_free(rule);
+	}
+}
+
+static int
+eth_flow_flush(struct rte_eth_dev *dev,
+	       struct rte_flow_error *error __rte_unused)
+{
+	eth_flow_free_all(dev->data->dev_private);
+
+	return 0;
+}
+
+static const struct rte_flow_ops eth_flow_ops = {
+	.validate = eth_flow_validate,
+	.create = eth_flow_create,
+	.destroy = eth_flow_destroy,
+	.flush = eth_flow_flush,
+};
+
 static int
 eth_dev_close(struct rte_eth_dev *dev)
 {
@@ -505,12 +639,22 @@ eth_dev_close(struct rte_eth_dev *dev)
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
 		return 0;
 
+	eth_flow_free_all(dev->data->dev_private);
+
 	/* mac_addrs must not be freed alone because part of dev_private */
 	dev->data->mac_addrs = NULL;
 
 	return 0;
 }
 
+static int
+eth_flow_ops_get(struct rte_eth_dev *dev __rte_unused,
+		 const struct rte_flow_ops **ops)
+{
+	*ops = &eth_flow_ops;
+	return 0;
+}
+
 static const struct eth_dev_ops ops = {
 	.dev_close = eth_dev_close,
 	.dev_start = eth_dev_start,
@@ -529,7 +673,8 @@ static const struct eth_dev_ops ops = {
 	.reta_update = eth_rss_reta_update,
 	.reta_query = eth_rss_reta_query,
 	.rss_hash_update = eth_rss_hash_update,
-	.rss_hash_conf_get = eth_rss_hash_conf_get
+	.rss_hash_conf_get = eth_rss_hash_conf_get,
+	.flow_ops_get = eth_flow_ops_get,
 };
 
 static int
@@ -579,6 +724,8 @@ eth_dev_null_create(struct rte_vdev_device *dev, struct pmd_options *args)
 
 	rte_memcpy(internals->rss_key, default_rss_key, 40);
 
+	TAILQ_INIT(&internals->flow_list);
+
 	data = eth_dev->data;
 	data->nb_rx_queues = (uint16_t)nb_rx_queues;
 	data->nb_tx_queues = (uint16_t)nb_tx_queues;
-- 
2.53.0


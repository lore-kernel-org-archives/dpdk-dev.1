Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7ACC606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Uf2vBDPQ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5F3DC427E5;
	Fri, 11 Dec 2026 19:30:27 +0100 (CET)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by mails.dpdk.org (Postfix) with ESMTPS id C9574427D0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:25 +0100 (CET)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8b68e59ab33so930864b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013824;
 x=1797618624; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XCqRC9UJoocbzE8I0OEvZ3mHqOhjiG3CAu6Axh/DYhQ=;
 b=Uf2vBDPQncppOHCIv6lMCAgmI/k+/bAZkeixRVy2bJmkO1sY9WqqK0ErHAAMr3ZYM0
 H9aK2u77blbTKEMq6BBGCO+vDBnNAJaXA0BlrXrVDcSdAFjqr3Uri8V9mFTjgdCLu+eM
 OtgpnhARDL+5srYgZa73ZB99n5zoDiXoqjLfqXteEGd7OdwUSdFYctl9tiWkLFP3fkYx
 QvOd42W9BeKr6pOybKRbZePszD0rktZAHxCOXRXIkz5EMH5jLVg0gH719KnaPTj6KuU0
 02lsW5TmVXNdv0ptr+0Pxsqh8Yjbpzx2+w6onRRZxGvSCKdycXu0KkQ0+buteouPhNTU
 pndg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013824; x=1797618624;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XCqRC9UJoocbzE8I0OEvZ3mHqOhjiG3CAu6Axh/DYhQ=;
 b=Wgqy+NrhfJOevpKzBKFcVcZmHCKJmBEiyta9LEkdKkkqZI+malYhnMKsRqQ9qUuSax
 WFLO5Nl3eKO8EnmS8wsJkUv1mQp+/QzVl7yDJTMcxDwHiFwdAWgxGyg2NpxXLbqo7Dna
 JJ0sC4DAe8rD0gAVbGYPVwwbT8UiV9FBGI04D5hzaUKPHNWNkXJqBOA5KzmsLRRA8aqJ
 CVdCL9qchYWtVfLtK0zejspYRdi2uIGjwK2X3zcgBl+bKTI0VU71xSWggfnBaHLeqfQC
 +YniOxf2/nFq1hrv6yN1jFdv8Cuo/ggWrT80dFuKpJNl2hVcHgfILtRbzap98sMIe9OW
 Mbzw==
X-Gm-Message-State: AB4q+uE8lnm0sZbiX0C/xVcGBi9Vy7MTrUK2KoACA42hQNFrwUFko/Pq
 NROWxotViqsOTq91u73I49ME8yLxSIopzeVLBC1UBkzXsuhpQ4B40k1dTOrjxKEMLFoXFOpupg9
 6BhnYflI=
X-Gm-Gg: AZFdTZcRjvfbNl2Yte/R0/sllkI6lJ2hWT2VPjCjwdxmXLyAlt8m3V7WZaO+NU0p0C0
 hhp/CtzYWKgs4uILVT4tYMsM529tvG+9RP479RO0z1EpqkUdv9Wu4o1rwoCAQE1nYFqEDC+8CUX
 k1j26LcfidEX6eIMNuoUW6yAJfnpB0SxezP4u/2MvYkff7dNnLgbzw2jQEVl5v6CzpUdZKNvvaR
 jdG+h1xSo/OIbTqIqx30QdPhV0sxVJQUc/G82gQt+MYWKP1Pc/63H3MEcDI2HZ1mI62fuwh4qCy
 ssRr06eDv+Q/wQYM5HEnxcFvAeixVAJtM08rcChczMqTE4IrflZxyEP21GtwAIc1V9iUCp1Bbil
 qP0gvHblknOOzJZahSJ3UAGTo3Yg2CAGdgpbonC6WsdNkOBuu+fKPO/4KrsFTSNxHHjpCTtOs+1
 CKoHfKWcbx5dZg1H84wHWitdAL8Fg7Ya5fJkxT3Wo5BLpp4s5FnsOJPg94U/kyp9HbKjvP0PVB2
 lWNSN8YFPZO4APmJhwYQPXh4jhKekayF330ip4i7T5KUdGuX62PAcNj6akAAp8WVvZbv/uMziY6
 aNGvcjX38eccJ0/4Nb5/WR7/6WBTVqqgDYzFXcgQAkE5xrCGBP0G3KBA6PEZNStO/uwrW3/Jezg
 D3kb1Nw1lPkA+rg==
X-Received: by 2002:a17:90a:d603:b0:3b3:c04e:4b74 with SMTP id
 98e67ed59e1d1-3b8ba6d9b9amr2979274a91.15.1797013824178; 
 Fri, 11 Dec 2026 10:30:24 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:23 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Tetsuya Mukawa <mtetsuyah@gmail.com>
Subject: [PATCH 03/19] net/null: add flow operations
Date: Fri, 11 Dec 2026 10:28:31 -0800
Message-ID: <20261211183019.955767-4-stephen@networkplumber.org>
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
 drivers/net/null/rte_eth_null.c | 154 +++++++++++++++++++++++++++++++-
 1 file changed, 153 insertions(+), 1 deletion(-)

diff --git a/drivers/net/null/rte_eth_null.c b/drivers/net/null/rte_eth_null.c
index a2f70fee79..ba8d114e2b 100644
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
 
+/* This is dummy handle returned on flow create */
+struct null_flow {
+	TAILQ_ENTRY(null_flow) next;
+};
+
+TAILQ_HEAD(null_flow_list, null_flow);
+
 struct null_queue {
 	struct pmd_internals *internals;
 
@@ -70,6 +79,10 @@ struct pmd_internals {
 			RTE_ETH_RETA_GROUP_SIZE];
 
 	uint8_t rss_key[40];                /**< 40-byte hash key. */
+
+	/* Accepted flow rules, protected by flow_lock. */
+	struct null_flow_list flow_list;
+	rte_spinlock_t flow_lock;
 };
 static struct rte_eth_link pmd_link = {
 	.link_speed = RTE_ETH_SPEED_NUM_10G,
@@ -496,6 +509,130 @@ eth_mac_address_set(__rte_unused struct rte_eth_dev *dev,
 	return 0;
 }
 
+/*
+ * Only accept an empty rules for testing.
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
+	rte_spinlock_lock(&internals->flow_lock);
+	TAILQ_INSERT_TAIL(&internals->flow_list, rule, next);
+	rte_spinlock_unlock(&internals->flow_lock);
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
+	rte_spinlock_lock(&internals->flow_lock);
+	TAILQ_FOREACH(rule, &internals->flow_list, next) {
+		if (rule == (struct null_flow *)flow) {
+			TAILQ_REMOVE(&internals->flow_list, rule, next);
+			rte_spinlock_unlock(&internals->flow_lock);
+			rte_free(rule);
+			return 0;
+		}
+	}
+	rte_spinlock_unlock(&internals->flow_lock);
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
+	rte_spinlock_lock(&internals->flow_lock);
+	while ((rule = TAILQ_FIRST(&internals->flow_list)) != NULL) {
+		TAILQ_REMOVE(&internals->flow_list, rule, next);
+		rte_free(rule);
+	}
+	rte_spinlock_unlock(&internals->flow_lock);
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
@@ -505,12 +642,23 @@ eth_dev_close(struct rte_eth_dev *dev)
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
 		return 0;
 
+	eth_flow_free_all(dev->data->dev_private);
+
 	/* mac_addrs must not be freed alone because part of dev_private */
 	dev->data->mac_addrs = NULL;
 
 	return 0;
 }
 
+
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
@@ -529,7 +677,8 @@ static const struct eth_dev_ops ops = {
 	.reta_update = eth_rss_reta_update,
 	.reta_query = eth_rss_reta_query,
 	.rss_hash_update = eth_rss_hash_update,
-	.rss_hash_conf_get = eth_rss_hash_conf_get
+	.rss_hash_conf_get = eth_rss_hash_conf_get,
+	.flow_ops_get = eth_flow_ops_get,
 };
 
 static int
@@ -579,6 +728,9 @@ eth_dev_null_create(struct rte_vdev_device *dev, struct pmd_options *args)
 
 	rte_memcpy(internals->rss_key, default_rss_key, 40);
 
+	TAILQ_INIT(&internals->flow_list);
+	rte_spinlock_init(&internals->flow_lock);
+
 	data = eth_dev->data;
 	data->nb_rx_queues = (uint16_t)nb_rx_queues;
 	data->nb_tx_queues = (uint16_t)nb_tx_queues;
-- 
2.53.0


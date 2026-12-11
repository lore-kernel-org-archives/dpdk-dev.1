Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E60606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=R7QpleM4
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 93289427DF;
	Fri, 11 Dec 2026 19:30:26 +0100 (CET)
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com
 [209.85.210.182])
 by mails.dpdk.org (Postfix) with ESMTPS id 5A04C4278F
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:25 +0100 (CET)
Received: by mail-pf1-f182.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so537453b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013824;
 x=1797618624; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Hs4q1mWPrAeGN55VxOf+gyXQptA9kCYmpT4iNaYyHu0=;
 b=R7QpleM4URoq83R7tNA8aVOZdA+GUorDJhLI7w5mOqksbaES6LjSlv889+xCJE1Rim
 2f/2i29twL3nlcEIcjUT+5/mq5QTXjg6UxOphCLcnSFaij30Zh3ZFaisXYeZCCLuAXyi
 nu+j0mrSF3SLmoHWpEHWulzO4Ze8Yb5surjlNPTSX4wounWRp/SKo7CDh+4TQED78TVj
 cyUocMA5NCNZxjsT/BEFC0Hh4zRtlwLNWTo4wd0NOFUvbwvyD9gIG1g76r7d0UEXOx6Y
 18H3EOPBkJej/f5ipnNRVRsvWdH4Okxj6kodvVdBMAT94wTWH9HRAv+0UliK9Tjuogq9
 RikQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013824; x=1797618624;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Hs4q1mWPrAeGN55VxOf+gyXQptA9kCYmpT4iNaYyHu0=;
 b=EjtIa9cm3n+fFZbglFRsFk10gH+mxXLz176h075FT6b+EmrGSKr8tW95TVkQoFgb1Z
 ExBqIP5xFYInHc00aOscybWA1sQgH3OQq3K3zh6UaLPs7O7e1ATsdDJTOp3EB6+/n46w
 ipqzb8kqy9EPWp11VpBKV4+cEYYZF1VD8GVZ1OLcIk13bS5OtuEkM7+8zVRwFImpQR6o
 8ld1JGoarvYZ21xSyyXpQxKl+HXHLAnzamAnexbAa9h4Ps3MAS4mkDlSFm2j1rKo48Up
 2enGN2MX9CzLZG9vFawovs3pPPls/QDc6ytDryS4EoseYA3QZP/3XNjjVcGuUX5hv8hn
 1Cfg==
X-Gm-Message-State: AB4q+uG2LbMDO5CtIZ4CZdeovMksDZ2X2BZkt17MVgmKSRlaCgsQ7M5O
 V29sLKK0aZn8GMhTiUewafV7lPdPKJJUw70tznRSh38YpHfCXUi32tqY6lBFA9VWzfxzoNc/kyS
 hvOBj
X-Gm-Gg: AZFdTZfzSM3+kTlBfWDDxz18qcglAWlKOmJGsIVtrLkyDkkGzwM12uHkWnBC8tgJ7DG
 rLcstYZ4UBUjJ8YdDCuvsBrA6PtQLkL0ISbzgUwBeoqADYNsNAp4LhiKflaMeLjHU7M5uu745SZ
 V5+Z3N+Wgd/wls4C5A5OJE1UCgoUePZO61RTR5cYfjYQqn+jderEnnbWrAfFfM7fp3j/cYMv23r
 w9qbqme8nqo3gHpKRy2k7tRQ2937Ui4Qh+UMpTAYkrRoct4LZhO1YhLw9EmSdT1RrcaTRWTsj/F
 OAnJpQXZBB6knRHi88/qlkEZqqGgWEKoHV4ALWyNwsHcUOPRYOqgI4lNM8i+lw+jV2ACrYPsplm
 7vRW+EULq6wPD9P2KvRWEjH1QGGc3idBWtYcxjARzbHcMB3TeXBIqaBDEJLjMSWD8eHfIZ2rnsv
 PwH82WZVNpnVAlKMH8aY5LymbNWO7R5P5M3fRzoMNJuFcm0r+Yy1h2vSxRIKRkmm8zr5k6D0ZTf
 aqIINiFNs16g1fwxHkRFHATV1PyYY7sx2SUnPOiciyo1+QsGadcy5FguyTbLCydn/PU14bB3DfT
 gj27QV9GwunRqvT+2idy9SWqr+Agc2YdWr+0Y9behrfotRAQ/QyolZqf6GXt0gWlNssl
X-Received: by 2002:a17:90a:d64c:b0:3b5:d94a:fdeb with SMTP id
 98e67ed59e1d1-3b8ba1df8b6mr2744087a91.6.1797013823404; 
 Fri, 11 Dec 2026 10:30:23 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:23 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>, Ori Kam <orika@nvidia.com>,
 Thomas Monjalon <thomas@monjalon.net>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>
Subject: [PATCH 02/19] ethdev: validate flow rule basics before calling driver
Date: Fri, 11 Dec 2026 10:28:30 -0800
Message-ID: <20261211183019.955767-3-stephen@networkplumber.org>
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

The ethdev layer had almost no validation of flow rules and that
forced extra checks and potential bugs in drivers.

Do the device independent checks once in rte_flow_validate(),
and rte_flow_create() before the rule reaches the driver:

 - attr, pattern and actions must be present
 - item and action types must be known
 - at least one direction attribute, unless the rule is a transfer rule
   where ingress and egress do not apply
 - reserved attribute bits must be zero
 - check that pattern and action list are END terminated.
 - add upper bounds on actions and patterns to allow for validation.
   (see RTE_FLOW_MAX_PATTERN and RTE_FLOW_MAX_ACTION in rte_config.h)

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 config/rte_config.h                           |   2 +
 doc/guides/prog_guide/ethdev/flow_offload.rst |   6 +
 doc/guides/rel_notes/release_27_03.rst        |  11 ++
 lib/ethdev/rte_flow.c                         | 141 +++++++++++++++++-
 lib/ethdev/rte_flow.h                         |   5 +
 5 files changed, 158 insertions(+), 7 deletions(-)

diff --git a/config/rte_config.h b/config/rte_config.h
index c2593d1c50..00ef8d1cd9 100644
--- a/config/rte_config.h
+++ b/config/rte_config.h
@@ -71,6 +71,8 @@
 #define RTE_MAX_QUEUES_PER_PORT 1024
 #define RTE_ETHDEV_RXTX_CALLBACKS 1
 #define RTE_MAX_MULTI_HOST_CTRLS 4
+#define RTE_FLOW_MAX_PATTERN 64
+#define RTE_FLOW_MAX_ACTION 64
 
 /* cryptodev defines */
 #define RTE_CRYPTO_MAX_DEVS 64
diff --git a/doc/guides/prog_guide/ethdev/flow_offload.rst b/doc/guides/prog_guide/ethdev/flow_offload.rst
index 60b26d868b..1a8c58d2dd 100644
--- a/doc/guides/prog_guide/ethdev/flow_offload.rst
+++ b/doc/guides/prog_guide/ethdev/flow_offload.rst
@@ -296,6 +296,12 @@ resulting pattern.
 
 Patterns are terminated by END items.
 
+A pattern may hold at most ``RTE_FLOW_MAX_PATTERN`` items, and an action list
+at most ``RTE_FLOW_MAX_ACTION`` actions, in both cases counting the END
+element. The limits are generous enough for any real rule; they exist so that
+a list which was never terminated is reported as an error instead of being
+walked past the end of the array.
+
 Examples:
 
 .. table:: TCPv4 as L4
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..04b33ad281 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -84,6 +84,17 @@ API Changes
    Also, make sure to start the actual text at the margin.
    =======================================================
 
+* **ethdev: added validation of rte_flow parameters**
+
+  * The ``attr``, ``pattern`` or ``actions`` are now validated.
+  * A rule must contain at least one direction ``transfer``, ``ingress``
+    or ``egress``.
+  * Reserved field bits are checked for zero.
+  * The pattern and action lists now have maximum size to
+    allow for checking for missing ``END``.
+    The upper bounds are configurable as
+    ``RTE_FLOW_MAX_PATTERN`` and ``RTE_FLOW_MAX_ACTION``.
+
 
 ABI Changes
 -----------
diff --git a/lib/ethdev/rte_flow.c b/lib/ethdev/rte_flow.c
index ae08e100fa..893dff0d99 100644
--- a/lib/ethdev/rte_flow.c
+++ b/lib/ethdev/rte_flow.c
@@ -441,6 +441,114 @@ rte_flow_ops_get(uint16_t port_id, struct rte_flow_error *error)
 	return ops;
 }
 
+/*
+ * Generic checks on the rule attributes, applied before handing the rule
+ * to the driver. Only restrictions mandated by the API contract are
+ * enforced here; anything device specific stays in the driver.
+ */
+static int
+flow_validate_attr(const struct rte_flow_attr *attr,
+		   struct rte_flow_error *error)
+{
+	if (attr == NULL)
+		return rte_flow_error_set(error, EINVAL,
+					  RTE_FLOW_ERROR_TYPE_ATTR, NULL,
+					  "missing attributes");
+
+	/* Direction attributes do not apply to a transfer rule. */
+	if (attr->transfer) {
+		if (attr->ingress || attr->egress)
+			return rte_flow_error_set(error, EINVAL,
+					  RTE_FLOW_ERROR_TYPE_ATTR, attr,
+					  "cannot use attr ingress/egress with attr transfer");
+	} else if (!attr->ingress && !attr->egress) {
+		return rte_flow_error_set(error, EINVAL,
+					  RTE_FLOW_ERROR_TYPE_ATTR, attr,
+					  "at least one direction attribute is required");
+	}
+
+	if (attr->reserved != 0)
+		return rte_flow_error_set(error, EINVAL,
+					  RTE_FLOW_ERROR_TYPE_ATTR, attr,
+					  "reserved attribute bits are not zero");
+
+	return 0;
+}
+
+/*
+ * Generic checks on the pattern, applied before handing the rule to the
+ * driver. Which items a device can match is device specific, so only the
+ * item types are checked here.
+ */
+static int
+flow_validate_pattern(const struct rte_flow_item pattern[],
+		      struct rte_flow_error *error)
+{
+	const struct rte_flow_item *item;
+	unsigned int n;
+
+	if (pattern == NULL)
+		return rte_flow_error_set(error, EINVAL,
+					  RTE_FLOW_ERROR_TYPE_ITEM_NUM, NULL,
+					  "missing pattern");
+
+	for (item = pattern, n = 0; n < RTE_FLOW_MAX_PATTERN; ++item, ++n) {
+		if (item->type == RTE_FLOW_ITEM_TYPE_END)
+			return 0;
+
+		/* Negative types are PMD private, the driver checks those. */
+		if ((int)item->type < 0)
+			continue;
+
+		if ((size_t)item->type >= RTE_DIM(rte_flow_desc_item) ||
+		    rte_flow_desc_item[item->type].name == NULL)
+			return rte_flow_error_set(error, ENOTSUP,
+					  RTE_FLOW_ERROR_TYPE_ITEM, item,
+					  "unknown item type");
+	}
+
+	return rte_flow_error_set(error, EINVAL,
+				  RTE_FLOW_ERROR_TYPE_ITEM_NUM, NULL,
+				  "pattern is too long or has no END item");
+}
+
+/*
+ * Generic checks on the action list, applied before handing the rule to
+ * the driver. Which actions a device supports and whether their
+ * configuration is usable is left to the driver.
+ */
+static int
+flow_validate_actions(const struct rte_flow_action actions[],
+		      struct rte_flow_error *error)
+{
+	const struct rte_flow_action *action;
+	unsigned int n;
+
+	if (actions == NULL)
+		return rte_flow_error_set(error, EINVAL,
+					  RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
+					  "missing actions");
+
+	for (action = actions, n = 0; n < RTE_FLOW_MAX_ACTION; ++action, ++n) {
+		if (action->type == RTE_FLOW_ACTION_TYPE_END)
+			return 0;
+
+		/* Negative types are PMD private, the driver checks those. */
+		if ((int)action->type < 0)
+			continue;
+
+		if ((size_t)action->type >= RTE_DIM(rte_flow_desc_action) ||
+		    rte_flow_desc_action[action->type].name == NULL)
+			return rte_flow_error_set(error, ENOTSUP,
+					  RTE_FLOW_ERROR_TYPE_ACTION, action,
+					  "unknown action type");
+	}
+
+	return rte_flow_error_set(error, EINVAL,
+				  RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
+				  "actions list is too long or has no END action");
+}
+
 /* Check whether a flow rule can be created on a given port. */
 RTE_EXPORT_SYMBOL(rte_flow_validate)
 int
@@ -454,15 +562,22 @@ rte_flow_validate(uint16_t port_id,
 	struct rte_eth_dev *dev = &rte_eth_devices[port_id];
 	int ret;
 
-	if (likely(!!attr) && attr->transfer &&
-	    (attr->ingress || attr->egress)) {
-		return rte_flow_error_set(error, EINVAL,
-					  RTE_FLOW_ERROR_TYPE_ATTR,
-					  attr, "cannot use attr ingress/egress with attr transfer");
-	}
-
+	/* Keep the port/driver error reported by rte_flow_ops_get(). */
 	if (unlikely(!ops))
 		return -rte_errno;
+
+	ret = flow_validate_attr(attr, error);
+	if (unlikely(ret != 0))
+		return ret;
+
+	ret = flow_validate_pattern(pattern, error);
+	if (unlikely(ret != 0))
+		return ret;
+
+	ret = flow_validate_actions(actions, error);
+	if (unlikely(ret != 0))
+		return ret;
+
 	if (likely(!!ops->validate)) {
 		fts_enter(dev);
 		ret = ops->validate(dev, attr, pattern, actions, error);
@@ -491,8 +606,15 @@ rte_flow_create(uint16_t port_id,
 	struct rte_flow *flow;
 	const struct rte_flow_ops *ops = rte_flow_ops_get(port_id, error);
 
+	/* Keep the port/driver error reported by rte_flow_ops_get(). */
 	if (unlikely(!ops))
 		return NULL;
+
+	if (unlikely(flow_validate_attr(attr, error) != 0 ||
+		     flow_validate_pattern(pattern, error) != 0 ||
+		     flow_validate_actions(actions, error) != 0))
+		return NULL;
+
 	if (likely(!!ops->create)) {
 		fts_enter(dev);
 		flow = ops->create(dev, attr, pattern, actions, error);
@@ -550,6 +672,11 @@ rte_flow_actions_update(uint16_t port_id,
 
 	if (unlikely(!ops))
 		return -rte_errno;
+
+	ret = flow_validate_actions(actions, error);
+	if (unlikely(ret != 0))
+		return ret;
+
 	if (likely(!!ops->actions_update)) {
 		fts_enter(dev);
 		ret = ops->actions_update(dev, flow, actions, error);
diff --git a/lib/ethdev/rte_flow.h b/lib/ethdev/rte_flow.h
index d406efcfb3..f2e0413394 100644
--- a/lib/ethdev/rte_flow.h
+++ b/lib/ethdev/rte_flow.h
@@ -4512,8 +4512,10 @@ rte_flow_dynf_metadata_register(void);
  *   Flow rule attributes.
  * @param[in] pattern
  *   Pattern specification (list terminated by the END pattern item).
+ *   At most RTE_FLOW_MAX_PATTERN items, including END.
  * @param[in] actions
  *   Associated actions (list terminated by the END action).
+ *   At most RTE_FLOW_MAX_ACTION actions, including END.
  * @param[out] error
  *   Perform verbose error reporting if not NULL. PMDs initialize this
  *   structure in case of error only.
@@ -4559,8 +4561,10 @@ rte_flow_validate(uint16_t port_id,
  *   Flow rule attributes.
  * @param[in] pattern
  *   Pattern specification (list terminated by the END pattern item).
+ *   At most RTE_FLOW_MAX_PATTERN items, including END.
  * @param[in] actions
  *   Associated actions (list terminated by the END action).
+ *   At most RTE_FLOW_MAX_ACTION actions, including END.
  * @param[out] error
  *   Perform verbose error reporting if not NULL. PMDs initialize this
  *   structure in case of error only.
@@ -4611,6 +4615,7 @@ rte_flow_destroy(uint16_t port_id,
  *   Flow rule handle to update.
  * @param[in] actions
  *   Associated actions (list terminated by the END action).
+ *   At most RTE_FLOW_MAX_ACTION actions, including END.
  * @param[out] error
  *   Perform verbose error reporting if not NULL. PMDs initialize this
  *   structure in case of error only.
-- 
2.53.0


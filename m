Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482C8606A322
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 23:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UNcd2QA/
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 06ED840E1F;
	Fri,  4 Dec 2026 00:27:06 +0100 (CET)
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com
 [209.85.160.72])
 by mails.dpdk.org (Postfix) with ESMTPS id CC34640E1E
 for <dev@dpdk.org>; Fri,  4 Dec 2026 00:27:04 +0100 (CET)
Received: by mail-oa1-f72.google.com with SMTP id
 586e51a60fabf-45a07949855so499301fac.2
 for <dev@dpdk.org>; Thu, 03 Dec 2026 15:27:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796340423; x=1796945223; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=QGWB7SGNeeBGU2chEuMDoPmfK4r73MPDe5AxMgjLOLM=;
 b=UNcd2QA/D6AKOS5F3ALaKXFMcIsnJIICIckLakTIOVYe4qcIT7r8US9b37xi02ZOH7
 khED6IH+ZR5V+GBD6V0lX4Z2O5qJbKapsWEA0mpdmd9OT2eBifzgwAxpVzG3vE86eXRy
 sM+AgYkif+KQFQLWV6xTtg/3UVOYEfMO7RBFhEI9J2y4DWnp9vhxsRKNGYiuY7uOsgun
 K8Qkp1Jwm8D3+wO5C82UF2bZLvrrK4qSnHgWdtzp47UObupilZPZXKG9hkcdPiwJ69+0
 w95GwH/r7lUCGGHc07+DHTnHcDSj5IKkRYzbLERDNfPc3pDYyV9hxbnvq3KHvivYL0YZ
 46DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796340423; x=1796945223;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QGWB7SGNeeBGU2chEuMDoPmfK4r73MPDe5AxMgjLOLM=;
 b=Qhn86IMhp/b2UDQDKgQaYA8xh2pdDUl/RT76AvraCc557wPXvKGIb+meDI7QX7TTy9
 l6U4xUSDPg+zDpeVobAKTcL/JNoSZ2kyx9nSKiegbMJiGJqevG67/NDj29CUzSFxxelc
 OEeCLxbdpul7DwRQYNTmqtvOU1sZzlJgGKgFE7aORCHXKXGDzo0CISrertQpkZgAqOQ6
 alQHF0wLsswjjGNM9QODhVIvGEjtZ9+F8WgbwaDpYEL/ZUZxarz/iO+m27noygZkcyGp
 BA0eR5tkHfGcS3pX+DkVoXrU3419uo3eAa4w803ZxP+H8CWmk5v1ihSpTPtuLs76UQ0b
 8mww==
X-Gm-Message-State: APuU4Z8oOjjhS5sQfO/XkhLa8ld11p+ciTB4YE8Whk0ncjPByl0hjIgk
 6+OrOcvKYgZ1+vwpbVZe7ivknMZ1fRWoZKxNW72zUd1G7JCY5mdA9WAB515ku7TKNiyD2DpMW/6
 /HG9s/Bws/HuidA==
X-Received: from jabge8.prod.google.com ([2002:a05:6638:6808:b0:621:d390:8d01])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:828:b0:71a:fe10:226a with SMTP id
 006d021491bc7-71bf21af7b3mr189897eaf.65.1796340423209; 
 Thu, 03 Dec 2026 15:27:03 -0800 (PST)
Date: Thu,  3 Dec 2026 15:26:33 -0800
In-Reply-To: <20261203232637.1044501-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203232637.1044501-11-joshwash@google.com>
Subject: [PATCH 10/12] net/gve: reject unsupported flow attributes and item
 masks
From: Joshua Washington <joshwash@google.com>
To: Joshua Washington <joshwash@google.com>,
 "Jasper Tran O'Leary" <jtranoleary@google.com>
Cc: dev@dpdk.org, stable@dpdk.org
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jasper Tran O'Leary <jtranoleary@google.com>

Flow attribute and pattern validation silently ignores several match
criteria which are either malformed or unsupported by gVNIC instead of
returning an error.

A rule specifying a non-zero flow group or non-zero mask bits on header
fields which are not currently supported on gVNIC (such as TCP flags or
IP TTL) is incorrectly accepted and programmed into group 0 with only
supported 5-tuple fields, creating a broader rule than requested.

On the other hand, rules which pass a mask with a null spec and rules
which include non-zero reserved attribute bits are invalid by definition
and should be rejected.

Fix flow validation by rejecting non-zero flow group and reserved
attributes, rejecting masks without a spec, and validating item masks
against each protocol's supported fields. Also mask rule keys with the
active mask so unmasked spec bits are cleared, and document the flow
group limitation.

Fixes: 82ef40fb2e7e ("net/gve: support flow API")
Cc: stable@dpdk.org

Signed-off-by: Jasper Tran O'Leary <jtranoleary@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
---
 doc/guides/nics/gve.rst         |   1 +
 drivers/net/gve/gve_flow_rule.c | 241 +++++++++++++++++++++++++-------
 2 files changed, 192 insertions(+), 50 deletions(-)

diff --git a/doc/guides/nics/gve.rst b/doc/guides/nics/gve.rst
index cf6a38f97a..5a1efad05b 100644
--- a/doc/guides/nics/gve.rst
+++ b/doc/guides/nics/gve.rst
@@ -130,6 +130,7 @@ Security Protocols
 
 - Flow steering operations are only supported in the primary process.
 - Only ingress flow rules are allowed.
+- Flow groups are not supported (must be 0).
 - Flow priorities are not supported (must be 0).
 - Masking is limited to full matches i.e. ``0x00...0`` or ``0xFF...F``.
 
diff --git a/drivers/net/gve/gve_flow_rule.c b/drivers/net/gve/gve_flow_rule.c
index aec039c32b..e59e026bc0 100644
--- a/drivers/net/gve/gve_flow_rule.c
+++ b/drivers/net/gve/gve_flow_rule.c
@@ -35,127 +35,246 @@ gve_validate_flow_attr(const struct rte_flow_attr *attr,
 				"Priority levels are not supported");
 		return -EINVAL;
 	}
+	if (attr->group != 0) {
+		rte_flow_error_set(error, EINVAL,
+				   RTE_FLOW_ERROR_TYPE_ATTR_GROUP, attr,
+				   "Flow groups are not supported");
+		return -EINVAL;
+	}
+	if (attr->reserved != 0) {
+		rte_flow_error_set(error, EINVAL,
+				   RTE_FLOW_ERROR_TYPE_ATTR, attr,
+				   "Reserved flow attributes must be zero");
+		return -EINVAL;
+	}
 
 	return 0;
 }
 
-static void
+static bool
+gve_flow_mask_is_supported(const void *mask, const void *sup_mask, size_t size)
+{
+	const uint8_t *m = mask;
+	const uint8_t *s = sup_mask;
+	size_t i;
+
+	for (i = 0; i < size; i++) {
+		if ((m[i] & ~s[i]) != 0)
+			return false;
+	}
+
+	return true;
+}
+
+static int
 gve_parse_ipv4(const struct rte_flow_item *item,
-	       struct gve_flow_rule_params *rule)
+	       struct gve_flow_rule_params *rule,
+	       struct rte_flow_error *error)
 {
-	if (item->spec) {
+	if (item->spec != NULL) {
 		const struct rte_flow_item_ipv4 *spec = item->spec;
 		const struct rte_flow_item_ipv4 *mask =
-			item->mask ? item->mask : &rte_flow_item_ipv4_mask;
+			item->mask != NULL ? item->mask :
+					     &rte_flow_item_ipv4_mask;
+
+		if (item->mask != NULL &&
+		    !gve_flow_mask_is_supported(mask, &rte_flow_item_ipv4_mask,
+						sizeof(*mask))) {
+			rte_flow_error_set(error, EINVAL,
+					   RTE_FLOW_ERROR_TYPE_ITEM_MASK, item,
+					   "Unsupported fields set in item mask");
+			return -EINVAL;
+		}
 
-		rule->key.src_ip[0] = spec->hdr.src_addr;
-		rule->key.dst_ip[0] = spec->hdr.dst_addr;
+		rule->key.src_ip[0] = spec->hdr.src_addr & mask->hdr.src_addr;
+		rule->key.dst_ip[0] = spec->hdr.dst_addr & mask->hdr.dst_addr;
 		rule->mask.src_ip[0] = mask->hdr.src_addr;
 		rule->mask.dst_ip[0] = mask->hdr.dst_addr;
 	}
+
+	return 0;
 }
 
-static void
+static int
 gve_parse_ipv6(const struct rte_flow_item *item,
-	       struct gve_flow_rule_params *rule)
+	       struct gve_flow_rule_params *rule,
+	       struct rte_flow_error *error)
 {
-	if (item->spec) {
+	if (item->spec != NULL) {
 		const struct rte_flow_item_ipv6 *spec = item->spec;
 		const struct rte_flow_item_ipv6 *mask =
-			item->mask ? item->mask : &rte_flow_item_ipv6_mask;
+			item->mask != NULL ? item->mask :
+					     &rte_flow_item_ipv6_mask;
 		const __be32 *src_ip = (const __be32 *)&spec->hdr.src_addr;
 		const __be32 *src_mask = (const __be32 *)&mask->hdr.src_addr;
 		const __be32 *dst_ip = (const __be32 *)&spec->hdr.dst_addr;
 		const __be32 *dst_mask = (const __be32 *)&mask->hdr.dst_addr;
 		int i;
 
+		if (item->mask != NULL &&
+		    !gve_flow_mask_is_supported(mask, &rte_flow_item_ipv6_mask,
+						sizeof(*mask))) {
+			rte_flow_error_set(error, EINVAL,
+					   RTE_FLOW_ERROR_TYPE_ITEM_MASK, item,
+					   "Unsupported fields set in item mask");
+			return -EINVAL;
+		}
+
 		/*
 		 * The device expects IPv6 addresses as an array of 4 32-bit words
 		 * in reverse word order (the MSB word at index 3 and the LSB word
 		 * at index 0). We must reverse the DPDK network byte order array.
 		 */
 		for (i = 0; i < 4; i++) {
-			rule->key.src_ip[3 - i] = src_ip[i];
-			rule->key.dst_ip[3 - i] = dst_ip[i];
+			rule->key.src_ip[3 - i] = src_ip[i] & src_mask[i];
+			rule->key.dst_ip[3 - i] = dst_ip[i] & dst_mask[i];
 			rule->mask.src_ip[3 - i] = src_mask[i];
 			rule->mask.dst_ip[3 - i] = dst_mask[i];
 		}
 	}
+
+	return 0;
 }
 
-static void
+static int
 gve_parse_udp(const struct rte_flow_item *item,
-	      struct gve_flow_rule_params *rule)
+	      struct gve_flow_rule_params *rule,
+	      struct rte_flow_error *error)
 {
-	if (item->spec) {
+	if (item->spec != NULL) {
 		const struct rte_flow_item_udp *spec = item->spec;
 		const struct rte_flow_item_udp *mask =
-			item->mask ? item->mask : &rte_flow_item_udp_mask;
+			item->mask != NULL ? item->mask :
+					     &rte_flow_item_udp_mask;
+
+		if (item->mask != NULL &&
+		    !gve_flow_mask_is_supported(mask, &rte_flow_item_udp_mask,
+						sizeof(*mask))) {
+			rte_flow_error_set(error, EINVAL,
+					   RTE_FLOW_ERROR_TYPE_ITEM_MASK, item,
+					   "Unsupported fields set in item mask");
+			return -EINVAL;
+		}
 
-		rule->key.src_port = spec->hdr.src_port;
-		rule->key.dst_port = spec->hdr.dst_port;
+		rule->key.src_port = spec->hdr.src_port & mask->hdr.src_port;
+		rule->key.dst_port = spec->hdr.dst_port & mask->hdr.dst_port;
 		rule->mask.src_port = mask->hdr.src_port;
 		rule->mask.dst_port = mask->hdr.dst_port;
 	}
+
+	return 0;
 }
 
-static void
+static int
 gve_parse_tcp(const struct rte_flow_item *item,
-	      struct gve_flow_rule_params *rule)
+	      struct gve_flow_rule_params *rule,
+	      struct rte_flow_error *error)
 {
-	if (item->spec) {
+	if (item->spec != NULL) {
 		const struct rte_flow_item_tcp *spec = item->spec;
 		const struct rte_flow_item_tcp *mask =
-			item->mask ? item->mask : &rte_flow_item_tcp_mask;
+			item->mask != NULL ? item->mask :
+					     &rte_flow_item_tcp_mask;
 
-		rule->key.src_port = spec->hdr.src_port;
-		rule->key.dst_port = spec->hdr.dst_port;
+		if (item->mask != NULL &&
+		    !gve_flow_mask_is_supported(mask, &rte_flow_item_tcp_mask,
+						sizeof(*mask))) {
+			rte_flow_error_set(error, EINVAL,
+					   RTE_FLOW_ERROR_TYPE_ITEM_MASK, item,
+					   "Unsupported fields set in item mask");
+			return -EINVAL;
+		}
+
+		rule->key.src_port = spec->hdr.src_port & mask->hdr.src_port;
+		rule->key.dst_port = spec->hdr.dst_port & mask->hdr.dst_port;
 		rule->mask.src_port = mask->hdr.src_port;
 		rule->mask.dst_port = mask->hdr.dst_port;
 	}
+
+	return 0;
 }
 
-static void
+static int
 gve_parse_sctp(const struct rte_flow_item *item,
-	       struct gve_flow_rule_params *rule)
+	       struct gve_flow_rule_params *rule,
+	       struct rte_flow_error *error)
 {
-	if (item->spec) {
+	if (item->spec != NULL) {
 		const struct rte_flow_item_sctp *spec = item->spec;
 		const struct rte_flow_item_sctp *mask =
-			item->mask ? item->mask : &rte_flow_item_sctp_mask;
+			item->mask != NULL ? item->mask :
+					     &rte_flow_item_sctp_mask;
 
-		rule->key.src_port = spec->hdr.src_port;
-		rule->key.dst_port = spec->hdr.dst_port;
+		if (item->mask != NULL &&
+		    !gve_flow_mask_is_supported(mask, &rte_flow_item_sctp_mask,
+						sizeof(*mask))) {
+			rte_flow_error_set(error, EINVAL,
+					   RTE_FLOW_ERROR_TYPE_ITEM_MASK, item,
+					   "Unsupported fields set in item mask");
+			return -EINVAL;
+		}
+
+		rule->key.src_port = spec->hdr.src_port & mask->hdr.src_port;
+		rule->key.dst_port = spec->hdr.dst_port & mask->hdr.dst_port;
 		rule->mask.src_port = mask->hdr.src_port;
 		rule->mask.dst_port = mask->hdr.dst_port;
 	}
+
+	return 0;
 }
 
-static void
+static int
 gve_parse_esp(const struct rte_flow_item *item,
-	      struct gve_flow_rule_params *rule)
+	      struct gve_flow_rule_params *rule,
+	      struct rte_flow_error *error)
 {
-	if (item->spec) {
+	if (item->spec != NULL) {
 		const struct rte_flow_item_esp *spec = item->spec;
 		const struct rte_flow_item_esp *mask =
-			item->mask ? item->mask : &rte_flow_item_esp_mask;
+			item->mask != NULL ? item->mask :
+					     &rte_flow_item_esp_mask;
+
+		if (item->mask != NULL &&
+		    !gve_flow_mask_is_supported(mask, &rte_flow_item_esp_mask,
+						sizeof(*mask))) {
+			rte_flow_error_set(error, EINVAL,
+					   RTE_FLOW_ERROR_TYPE_ITEM_MASK, item,
+					   "Unsupported fields set in item mask");
+			return -EINVAL;
+		}
 
-		rule->key.spi = spec->hdr.spi;
+		rule->key.spi = spec->hdr.spi & mask->hdr.spi;
 		rule->mask.spi = mask->hdr.spi;
 	}
+
+	return 0;
 }
 
-static void
-gve_parse_ah(const struct rte_flow_item *item, struct gve_flow_rule_params *rule)
+static int
+gve_parse_ah(const struct rte_flow_item *item,
+	     struct gve_flow_rule_params *rule,
+	     struct rte_flow_error *error)
 {
-	if (item->spec) {
+	if (item->spec != NULL) {
 		const struct rte_flow_item_ah *spec = item->spec;
 		const struct rte_flow_item_ah *mask =
-			item->mask ? item->mask : &rte_flow_item_ah_mask;
+			item->mask != NULL ? item->mask :
+					     &rte_flow_item_ah_mask;
 
-		rule->key.spi = spec->spi;
+		if (item->mask != NULL &&
+		    !gve_flow_mask_is_supported(mask, &rte_flow_item_ah_mask,
+						sizeof(*mask))) {
+			rte_flow_error_set(error, EINVAL,
+					   RTE_FLOW_ERROR_TYPE_ITEM_MASK, item,
+					   "Unsupported fields set in item mask");
+			return -EINVAL;
+		}
+
+		rule->key.spi = spec->spi & mask->spi;
 		rule->mask.spi = mask->spi;
 	}
+
+	return 0;
 }
 
 static int
@@ -166,6 +285,7 @@ gve_validate_and_parse_flow_pattern(const struct rte_flow_item pattern[],
 	const struct rte_flow_item *item = pattern;
 	enum rte_flow_item_type l3_type = RTE_FLOW_ITEM_TYPE_VOID;
 	enum rte_flow_item_type l4_type = RTE_FLOW_ITEM_TYPE_VOID;
+	int err;
 
 	if (pattern == NULL) {
 		rte_flow_error_set(error, EINVAL,
@@ -175,7 +295,9 @@ gve_validate_and_parse_flow_pattern(const struct rte_flow_item pattern[],
 	}
 
 	for (; item->type != RTE_FLOW_ITEM_TYPE_END; item++) {
-		if (item->last) {
+		if (item->type == RTE_FLOW_ITEM_TYPE_VOID)
+			continue;
+		if (item->last != NULL) {
 			/* Last and range are not supported as match criteria. */
 			rte_flow_error_set(error, EINVAL,
 					   RTE_FLOW_ERROR_TYPE_ITEM,
@@ -183,9 +305,14 @@ gve_validate_and_parse_flow_pattern(const struct rte_flow_item pattern[],
 					   "No support for range");
 			return -EINVAL;
 		}
+		if (item->spec == NULL && item->mask != NULL) {
+			rte_flow_error_set(error, EINVAL,
+					   RTE_FLOW_ERROR_TYPE_ITEM,
+					   item,
+					   "Mask cannot be specified without spec");
+			return -EINVAL;
+		}
 		switch (item->type) {
-		case RTE_FLOW_ITEM_TYPE_VOID:
-			break;
 		case RTE_FLOW_ITEM_TYPE_IPV4:
 			if (l3_type != RTE_FLOW_ITEM_TYPE_VOID) {
 				rte_flow_error_set(error, EINVAL,
@@ -194,7 +321,9 @@ gve_validate_and_parse_flow_pattern(const struct rte_flow_item pattern[],
 						   "Multiple L3 items not supported");
 				return -EINVAL;
 			}
-			gve_parse_ipv4(item, rule);
+			err = gve_parse_ipv4(item, rule, error);
+			if (err != 0)
+				return err;
 			l3_type = item->type;
 			break;
 		case RTE_FLOW_ITEM_TYPE_IPV6:
@@ -205,7 +334,9 @@ gve_validate_and_parse_flow_pattern(const struct rte_flow_item pattern[],
 						   "Multiple L3 items not supported");
 				return -EINVAL;
 			}
-			gve_parse_ipv6(item, rule);
+			err = gve_parse_ipv6(item, rule, error);
+			if (err != 0)
+				return err;
 			l3_type = item->type;
 			break;
 		case RTE_FLOW_ITEM_TYPE_UDP:
@@ -216,7 +347,9 @@ gve_validate_and_parse_flow_pattern(const struct rte_flow_item pattern[],
 						   "Multiple L4 items not supported");
 				return -EINVAL;
 			}
-			gve_parse_udp(item, rule);
+			err = gve_parse_udp(item, rule, error);
+			if (err != 0)
+				return err;
 			l4_type = item->type;
 			break;
 		case RTE_FLOW_ITEM_TYPE_TCP:
@@ -227,7 +360,9 @@ gve_validate_and_parse_flow_pattern(const struct rte_flow_item pattern[],
 						   "Multiple L4 items not supported");
 				return -EINVAL;
 			}
-			gve_parse_tcp(item, rule);
+			err = gve_parse_tcp(item, rule, error);
+			if (err != 0)
+				return err;
 			l4_type = item->type;
 			break;
 		case RTE_FLOW_ITEM_TYPE_SCTP:
@@ -238,7 +373,9 @@ gve_validate_and_parse_flow_pattern(const struct rte_flow_item pattern[],
 						   "Multiple L4 items not supported");
 				return -EINVAL;
 			}
-			gve_parse_sctp(item, rule);
+			err = gve_parse_sctp(item, rule, error);
+			if (err != 0)
+				return err;
 			l4_type = item->type;
 			break;
 		case RTE_FLOW_ITEM_TYPE_ESP:
@@ -249,7 +386,9 @@ gve_validate_and_parse_flow_pattern(const struct rte_flow_item pattern[],
 						   "Multiple L4 items not supported");
 				return -EINVAL;
 			}
-			gve_parse_esp(item, rule);
+			err = gve_parse_esp(item, rule, error);
+			if (err != 0)
+				return err;
 			l4_type = item->type;
 			break;
 		case RTE_FLOW_ITEM_TYPE_AH:
@@ -260,7 +399,9 @@ gve_validate_and_parse_flow_pattern(const struct rte_flow_item pattern[],
 						   "Multiple L4 items not supported");
 				return -EINVAL;
 			}
-			gve_parse_ah(item, rule);
+			err = gve_parse_ah(item, rule, error);
+			if (err != 0)
+				return err;
 			l4_type = item->type;
 			break;
 		default:
-- 
2.56.1.915.g69d5ec7298-goog


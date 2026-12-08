Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFE7606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Xi58d964
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 08E3542DBE;
	Wed,  9 Dec 2026 00:04:38 +0100 (CET)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by mails.dpdk.org (Postfix) with ESMTPS id B1A2242DFA
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:36 +0100 (CET)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f0426a65e0so2139915ad.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771075;
 x=1797375875; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YGQ9mj4gYN7eAZtNHAd8emCvy98YT4Nfor2EC2ZyA+E=;
 b=Xi58d964ncS096EbZciX1yOklHebOSVhAzMkaWZJYm50pdQVK4kucpLSU8LVmcK5Mg
 gxVxKfMZ4b515m1AQnUJkdOEyscoy8PY+g/gRfssZOW5IISe5EGl9lnBNbkW67uERdNi
 4421lm5eVSD/bMhyF7w/6XWrOVJEKqIQyWnGvfaljE+jz5lWLAq5x7fhx81cSCozepCV
 CUpP3aCMGKsp1nw7ZDYtg0XJr/+iF05P1TSkorQFY8pbIzIkwI1CXBRCaDGX3+pIP5+3
 owiLGgkat5pHf779zuQAWTV/eaiNjVRk6BdMPxmMxAInR8r/WLuk0XnjWaX7crU+NjkQ
 pfSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771075; x=1797375875;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YGQ9mj4gYN7eAZtNHAd8emCvy98YT4Nfor2EC2ZyA+E=;
 b=IWVu1/vkJ7FIAI/xqvBFqYKjE3eFWnmQK40poo/13ZJ9wQ/FUpsKjA4My6MAIURRNE
 KYW1VzvmaktXJ2Lc9rsgrzzOXDZYJs8Ey69a9KcR4LdkLahza4P2kJaUwhSXMtxmYTdk
 w7FbTUlEZzBXjEYEES9I2WLRke5Z/Hys/kplEJ+KVXOZ6Wm+hUV+CrqaO9CBwSZKLRnX
 vbQplMGB5j0o+WpKMlrFR6mNH6LO7JZ5rcFXrDKxpsZOJTgK2H/XmfjFBdttM00ja0tz
 4RhyShgkRprVhuXDMSSDY+A+eL1eA4aoYElHHHoAY6YRiI/m7ERgbnBvA3V+tgDzRFhy
 afxA==
X-Gm-Message-State: AB4q+uEYgS+ab4pKZHEcXPaQrwuUN+OYLYMuwAI+ys3GzRGJksCpIniv
 5SEQZf0yUKkA62BI/2V9pbahoBOOBery/oqQ+KrFguHLFifL3U7z70TO3OCU8crs2F/gwCv7X8K
 nyqM9g6s=
X-Gm-Gg: AZFdTZdE4bdAaGYg4cqSVThrPtWamRzq4pjWq5WyuCDwsREMnkMvuINiqyZLjrYtsk8
 bjPO5T1RDst1vQ5NTDhHVs2UQLcENGweANTGZwUAIJIXe6q9YfSa9GTHfFyNyoDQrNfhBXKeJiZ
 DS8Y0BRlA+Ud2JNrxVEN/6aPlfa4mi+AnCmmF2X5l9Far5HNIW9kovHwgf+lCJifLCmFkUNCoz/
 1wfP1xnCPSh4P8xpzYbxwD8KG8qes/T2PfIC9W16VMYssXEojVDQ8PKSfs1OwWR0HGjZt9TEyd7
 MO3qxNBoQlcBGooF6RHViR1BB6aNMy9fsFaLNn3YJX08qdTW//2yrs0ccHd74O3wrRtAkYwFsr6
 VPaBXcawg/FAuKvf/LoxL9JJNWL4opRVWtcC8H5e1yFA9RxqC9wILRZHHKVVymNGSD3QPkJDT04
 j/3cIGUfjpZPLalCcfscxl78pL4KX56KRDdBwR1bHWViJWZpQNspvzwzznHVvrK/+rahPVzc+qB
 9fb2+0p/9vdtG+DLavdHK+IuIIy7Yypt7feG9jJcTwRC/ojH8wPRzLwQRp6NjMFDQgsKyzxAoAp
 F7AlJ6guwEWRCs8UxxJc03YfUznS3A3Bx4W8iUyWAMkRphMA5kZd0EnIa2yMSKNaN2Vq
X-Received: by 2002:a17:903:b0e:b0:2f0:313b:3f99 with SMTP id
 d9443c01a7336-2f42c550ab7mr7413545ad.46.1796771075075; 
 Tue, 08 Dec 2026 15:04:35 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:34 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>,
 Anatoly Burakov <anatoly.burakov@intel.com>
Subject: [PATCH v6 31/68] net/ice: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:15 -0800
Message-ID: <20261208230338.1352062-32-stephen@networkplumber.org>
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

parse_u32() open codes the errno, end pointer and range checks that the
helper does.

parse_tx_sched_levels() assigns before validating and uses base 0, so a
leading zero silently selects octal.

handle_field_offs_arg() converts with atoi(), which reports no error.
Convert with rte_kvargs_to_int() instead. The range starts at zero,
which keeps the old isdigit() rejection of a negative value: -1 is used
internally to mean that no extraction field is configured.

hw_debug_mask is a bare hexadecimal mask, so use
rte_kvargs_handle_hex64() for it rather than a decimal handler.

The five boolean arguments each went through parse_bool(), which the
typed handler replaces. A bare key such as "safe-mode-support" now
enables the option, and the usual spellings are accepted.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/intel/ice/ice_ethdev.c | 112 +++++++----------------------
 1 file changed, 26 insertions(+), 86 deletions(-)

diff --git a/drivers/net/intel/ice/ice_ethdev.c b/drivers/net/intel/ice/ice_ethdev.c
index 3de9840e7c..8dc1483883 100644
--- a/drivers/net/intel/ice/ice_ethdev.c
+++ b/drivers/net/intel/ice/ice_ethdev.c
@@ -8,6 +8,7 @@
 
 #include <ctype.h>
 #include <fcntl.h>
+#include <limits.h>
 #include <stdio.h>
 #include <sys/types.h>
 #include <sys/stat.h>
@@ -15,6 +16,7 @@
 #include <math.h>
 
 #include <rte_tailq.h>
+#include <rte_kvargs.h>
 #include <rte_os_shim.h>
 
 #include "eal_firmware.h"
@@ -759,18 +761,20 @@ handle_proto_xtr_arg(__rte_unused const char *key, const char *value,
 }
 
 static int
-handle_field_offs_arg(__rte_unused const char *key, const char *value,
-				void *offs_args)
+handle_field_offs_arg(const char *key, const char *value, void *offs_args)
 {
-	int *offset = offs_args;
+	int64_t offset;
 
-	if (value == NULL || offs_args == NULL)
+	if (offs_args == NULL)
 		return -EINVAL;
 
-	if (!isdigit(*value))
-		return -1;
+	/* A negative offset is reserved: -1 means no field is configured. */
+	if (rte_kvargs_to_int(value, 0, INT_MAX, &offset) < 0) {
+		PMD_DRV_LOG(ERR, "Invalid %s, must be a non-negative offset", key);
+		return -EINVAL;
+	}
 
-	*offset = atoi(value);
+	*(int *)offs_args = offset;
 
 	return 0;
 }
@@ -2169,83 +2173,19 @@ ice_base_queue_get(struct ice_pf *pf)
 	}
 }
 
-static int
-parse_bool(const char *key, const char *value, void *args)
-{
-	bool *i = args;
-
-	if (value == NULL || value[0] == '\0') {
-		PMD_DRV_LOG(WARNING, "key:\"%s\", requires a value, which must be 0 or 1", key);
-		return -1;
-	}
-	if (value[1] != '\0' || (value[0] != '0' && value[0] != '1')) {
-		PMD_DRV_LOG(WARNING, "invalid value:\"%s\" for key:\"%s\", value must be 0 or 1",
-			value, key);
-		return -1;
-	}
-
-	*i = (value[0] == '1');
-	return 0;
-}
-
-static int
-parse_u64(const char *key, const char *value, void *args)
-{
-	u64 *num = (u64 *)args;
-	u64 tmp;
-
-	errno = 0;
-	tmp = strtoull(value, NULL, 16);
-	if (errno) {
-		PMD_DRV_LOG(WARNING, "%s: \"%s\" is not a valid u64",
-			    key, value);
-		return -1;
-	}
-
-	*num = tmp;
-
-	return 0;
-}
-
-static int
-parse_u32(const char *key, const char *value, void *args)
-{
-	uint32_t *num = args;
-	unsigned long tmp;
-	char *endptr;
-
-	errno = 0;
-	tmp = strtoul(value, &endptr, 0);
-	if (errno != 0 || endptr == value || *endptr != '\0') {
-		PMD_DRV_LOG(WARNING, "%s: \"%s\" is not a valid u32", key, value);
-		return -1;
-	}
-	if (tmp > UINT32_MAX) {
-		PMD_DRV_LOG(WARNING, "%s: value \"%s\" is out of range", key, value);
-		return -1;
-	}
-
-	*num = (uint32_t)tmp;
-
-	return 0;
-}
-
 static int
 parse_tx_sched_levels(const char *key, const char *value, void *args)
 {
 	uint8_t *num = args;
-	long tmp;
-	char *endptr;
+	uint64_t tmp;
 
-	errno = 0;
-	tmp = strtol(value, &endptr, 0);
 	/* the value needs two stage validation, since the actual number of available
 	 * levels is not known at this point. Initially just validate that it is in
 	 * the correct range, between 3 and 8. Later validation will check that the
 	 * available layers on a particular port is higher than the value specified here.
 	 */
-	if (errno || *endptr != '\0' ||
-			tmp < (ICE_VSI_LAYER_OFFSET - 1) || tmp >= ICE_TM_MAX_LAYERS) {
+	if (rte_kvargs_to_uint(value, ICE_VSI_LAYER_OFFSET - 1,
+			       ICE_TM_MAX_LAYERS - 1, &tmp) < 0) {
 		PMD_DRV_LOG(WARNING, "%s: Invalid value \"%s\", should be in range [%d, %d]",
 			    key, value, ICE_VSI_LAYER_OFFSET - 1, ICE_TM_MAX_LAYERS - 1);
 		return -1;
@@ -2486,18 +2426,18 @@ static int ice_parse_devargs(struct rte_eth_dev *dev)
 	if (ret)
 		goto bail;
 
-	ret = rte_kvargs_process(kvlist, ICE_SAFE_MODE_SUPPORT_ARG,
-				 &parse_bool, &ad->devargs.safe_mode_support);
+	ret = rte_kvargs_process_opt(kvlist, ICE_SAFE_MODE_SUPPORT_ARG,
+				 rte_kvargs_handle_bool, &ad->devargs.safe_mode_support);
 	if (ret)
 		goto bail;
 
-	ret = rte_kvargs_process(kvlist, ICE_DEFAULT_MAC_DISABLE,
-				&parse_bool, &ad->devargs.default_mac_disable);
+	ret = rte_kvargs_process_opt(kvlist, ICE_DEFAULT_MAC_DISABLE,
+				rte_kvargs_handle_bool, &ad->devargs.default_mac_disable);
 	if (ret)
 		goto bail;
 
 	ret = rte_kvargs_process(kvlist, ICE_HW_DEBUG_MASK_ARG,
-				 &parse_u64, &ad->hw.debug_mask);
+				 rte_kvargs_handle_hex64, &ad->hw.debug_mask);
 	if (ret)
 		goto bail;
 
@@ -2511,8 +2451,8 @@ static int ice_parse_devargs(struct rte_eth_dev *dev)
 	if (ret)
 		goto bail;
 
-	ret = rte_kvargs_process(kvlist, ICE_RX_LOW_LATENCY_ARG,
-				 &parse_bool, &ad->devargs.rx_low_latency);
+	ret = rte_kvargs_process_opt(kvlist, ICE_RX_LOW_LATENCY_ARG,
+				 rte_kvargs_handle_bool, &ad->devargs.rx_low_latency);
 	if (ret)
 		goto bail;
 
@@ -2521,8 +2461,8 @@ static int ice_parse_devargs(struct rte_eth_dev *dev)
 	if (ret)
 		goto bail;
 
-	ret = rte_kvargs_process(kvlist, ICE_DDP_LOAD_SCHED_ARG,
-				 &parse_bool, &ad->devargs.ddp_load_sched);
+	ret = rte_kvargs_process_opt(kvlist, ICE_DDP_LOAD_SCHED_ARG,
+				 rte_kvargs_handle_bool, &ad->devargs.ddp_load_sched);
 	if (ret)
 		goto bail;
 
@@ -2532,12 +2472,12 @@ static int ice_parse_devargs(struct rte_eth_dev *dev)
 		goto bail;
 
 	ret = rte_kvargs_process(kvlist, ICE_RL_BURST_SIZE_ARG,
-				 &parse_u32, &ad->devargs.rl_burst_size);
+				 rte_kvargs_handle_u32, &ad->devargs.rl_burst_size);
 	if (ret)
 		goto bail;
 
-	ret = rte_kvargs_process(kvlist, ICE_SOURCE_PRUNE_ARG,
-				 &parse_bool, &ad->devargs.source_prune);
+	ret = rte_kvargs_process_opt(kvlist, ICE_SOURCE_PRUNE_ARG,
+				 rte_kvargs_handle_bool, &ad->devargs.source_prune);
 	if (ret)
 		goto bail;
 
-- 
2.53.0


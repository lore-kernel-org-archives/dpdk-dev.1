Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54160606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dk+XCPJh
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C4BBF42F01;
	Fri, 11 Dec 2026 19:49:08 +0100 (CET)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 160B042D87
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:00 +0100 (CET)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8e9316550d7so84664b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014938;
 x=1797619738; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YGQ9mj4gYN7eAZtNHAd8emCvy98YT4Nfor2EC2ZyA+E=;
 b=dk+XCPJhuePR8XKzpIVqJ0+SdMKJCcxSi5E+WNLAWmF1/QKLvd1gpDm8s/1RpyhGVY
 jsVn/e1hUkGrtOc78eWLURdh56aYwaf4W66u+Ertr0W5K6UBXGL6DVBtDVToN9qQWjct
 0J9jV5TVA5kvtqUNOFoYUV8gDjdviJdHBQhuK5AC3+sQLLISk3lhEe+ByWpwhpJaVxPK
 TsfrqxyAej6DPwNZo21LENR70VFwtsvmxdkFGN0UDkSIu/RIHGinU3SmG6ag5kVdPc9v
 1c40V5OwWjtyY9xYmxdOzfXacNbnM7LD5WX2/CKGFDYPTeFDt4RnpZP3LAcBsdTLb4Xn
 7nlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014938; x=1797619738;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YGQ9mj4gYN7eAZtNHAd8emCvy98YT4Nfor2EC2ZyA+E=;
 b=r/jtICeZsbpSFfINpRxjknyfgd9ZjsqWrM551+Lt5ILMwPeCQKkDi7ESp864FF8H2+
 OOlsKW9VNB/s9r5MoFDNdHDSRXB2wwyfO/JmC6n+fH2jGzPr6blItcrCMBmfmgPgLsxO
 86VeBuat5Ml7+oIpSSTrVoh+bXaPF1Lmjf5NgCJwvRULXZzIldocBKc+ya1OljvruaA2
 ef5l8U+DU8oshLbDSrXh7x4/KRgcJHAMuAFNnactifWOC6jyLb3TI4GB4w5Mp1JghVVu
 AYEoHM7kjkM/Bi/f0UWFRMkcu97+tL3A/eqoSnm3UHtHKSjmgLUS62UeDAjbXn1AuBLf
 +VJQ==
X-Gm-Message-State: AB4q+uFCn37h8jOYoLNiJOnnJIMh5lBsak/JsEBv3/mbA+3vrB7vxPj2
 0qfmxbvFzqXuumwRXl9tzVKO59CRqZXnpGx8iFlIDCnrj5bdyKEl1+a4QTY3sO3PTtL0V/k7k5G
 Cq1/y
X-Gm-Gg: AZFdTZfGcmbt4rAtYqqqBL/vNX0nrVXqBXLMkz1JD9uETkRbmUBAqig83VVTohV5Ttm
 4VGpWV5snVTJAQla6EJo6z1VqqZk38XO6bJUevoXi37mJ+TOWq1VUD846vTmw+t0Riz/d8Ol1QE
 7/pObiuMEjVRaYl8t1bZm7VePd1muCft39r4HvNl+PbgjCBNKzSeHvg+zMvnoU8MCwLvjy4VH2g
 OFGQwtBZRqu26y96Pk52VsMlYYiXqLqh1Ji/wVcJizX9ZEY/CNyuiTamoqM/TtgWUQSo1+iui/f
 0vGJw2RjqiWNI3EbewIgwPcSheTZ7UTQ5Y7T+b//EaMr7d1s/SaIvszFyXvV+Iesye244wPys7V
 xCGkaBbtdO7Po1TiWfiN4Nt0Orw3FhAulGwBEkv9h32+M3wr3ovxACCqMpQ/sZDwk3bXfvfe0ji
 KM6w8tbn5+s9u7qH0LzVBUOjERB128qj+cPeUFs8jpfbbHBBH21opr3Sip+aQ/b4Wgg6Eabk2v1
 t9ZRYybqIfwSvHDkScpJj0e7UCYIbqhDwUnjM2xE6uB3MB3Pj/74+EBYXSQAy1ypy3a6OTE0d//
 WA6IYAP4Q91S6zKOB4oFwNNCz3wCquNUlrYKypRWMMdkMZc0aFenhSvsJXbJCYnJJONGeJOzxjk
 mf+svJOwIGRP6/g==
X-Received: by 2002:a17:90b:440f:b0:3b5:dd3e:92a3 with SMTP id
 98e67ed59e1d1-3b8ba825763mr3027976a91.67.1797014938530; 
 Fri, 11 Dec 2026 10:48:58 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:58 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>,
 Anatoly Burakov <anatoly.burakov@intel.com>
Subject: [PATCH v7 32/69] net/ice: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:47 -0800
Message-ID: <20261211184829.1063545-33-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211184829.1063545-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261211184829.1063545-1-stephen@networkplumber.org>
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


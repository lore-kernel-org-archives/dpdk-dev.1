Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4712D606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 01:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KlIXHVQE
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 889F3402E1;
	Wed,  2 Dec 2026 02:12:05 +0100 (CET)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by mails.dpdk.org (Postfix) with ESMTPS id 4B48940679
 for <dev@dpdk.org>; Wed,  2 Dec 2026 02:12:04 +0100 (CET)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8a052aff9e9so8897205b3a.0
 for <dev@dpdk.org>; Tue, 01 Dec 2026 17:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796173923;
 x=1796778723; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h5w+9WajDYR4ahKCVyK94oPGD0ZlpbMOlu9zxTrPuyg=;
 b=KlIXHVQEuTMB2L1z3cWK1MqwiqAJcomnd9xA1JeJG+5gSEbr9PHAeqjKMS4BHgxL4E
 ciGfxvUZuzRm6IeaXt50VzyMI6BwyCnaeasXOPSHui2hA4E2lyntPjwOY2T+uZGlJh92
 E+zE2OZkJsmgd5m8U7J772eEJ1yL2ybAtr5cUOxDwgZ165OIyeIPspzacESgK/hXHA7P
 x5oSYlQfN48oLBiZ3Sr1mdvJAgVSX0UqNAFY1ULtmDtl/UzGlKXsSJe7S1pMgC3EM0mg
 qlVpTxn3tZnZf1JJgHATaWae2wllY4hhoo2LZR6MXbkpbmCQ8o8bpo5EmMq+k0xZTRyM
 r3ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796173923; x=1796778723;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h5w+9WajDYR4ahKCVyK94oPGD0ZlpbMOlu9zxTrPuyg=;
 b=GJq81IjngrLq954rlQHX1H2lEq814L6kEHblx4eb9BMt/I9L8GM1ddXfaczBuBSJ/R
 yJRUEWEQDdyvDxGLUlj9C03c5ten+cL83SW9JWzta4tbRilRdpuFDxXgczsT1wjrjDNJ
 NQ4up45aDkk3tIZxIY3yd+uxVfn8Mc6yz1ZsncnXcuYghmTolEtpJ8b1UGs9GjWzOQnm
 g4pq+f+bA7b5fWgfwUvfbTT9UsFZgBwSN149JBZ8Jc7vZIzPikBHfRNHUSxkmVpYn/ew
 SyvSIv1B30h+YdEn7MDNrhhR5myUg/svJuikyeoUFDatKkTH6rhClOGjaPwiDXYjUdIR
 Ugkw==
X-Gm-Message-State: APuU4Z+JViyA+50GaiLP04e+mcEj5zftWa9IpCwSFYr6kJilhUqAM1k8
 y0nvVMjSTJFzlH02lXB7U2h8Vx4MvXFP+K1qy4Wh8LSvkYd6BQcMV0lD62OUCSchlCHW3dGPmk1
 fUDjcbY8=
X-Gm-Gg: AZFdTZfAOH9WwhsY4aSZQars7/X+pJ8X+tiueHdhRk+M/2VmgP2HtAo/nVsHr1sOVGF
 dBdWgwQyX51RV/7lBO9wzCa2Qig1T1K5jzocZ4HRTSnld2r4yRZ39O46I/1F4XpYNGj9sUaN0Vm
 P/guuqGsYhwIy12Qch1icc2xs8cxHg/B5LJ0R7bYlyN7pylsQlbO2fua43alpVVK40mDsyJwzXR
 XM3Wkk/nvsx3qhIu0DOWIAFV37VGR+7unbcXatatt+nTtLSc/d4xU2ImuimVghB9fCZ0wS5oz3T
 5oDZEqbbOHUp4QFjwiKNKc6PruSxxLgf7Ah8iKBZlBzERZ+YK9LW9XfqTBwMCHJYQyADmUQEkmX
 v12vJVOkurKJDyfn7mOV+sw8HYaZ/ZsEi083xNaASXog3+D1CNs8GZIirhMg98HYmlnM3WjMR0F
 zpLJ/RBZQaacjw18nXTsKX/oaXUlzz8Z/+N5hf2dwOaqR0m9un81V3Iepq5I926/cLCwKDV0vsF
 0vwXN35/LQ/vMIUYh7GQHqrNsSHRMIPEE7GJtOzrIwwGter2eO/ABpdi2Em2rwSTXc2thzH++su
 gZR+9+seHgTvqrLtp+gJwaFXEfNUhRzn4QWpl9+Oyft3WZXFLmJ8467ylJA8D/hAZOwB
X-Received: by 2002:a05:6300:8095:b0:3de:8ee8:8323 with SMTP id
 adf61e73a8af0-4014c946a9emr35804499637.29.1796173922785; 
 Tue, 01 Dec 2026 17:12:02 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cdec1168866sm11120980a12.25.2026.12.01.17.12.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 17:12:02 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@nxp.com>,
 Jie Liu <liujie5@linkdatatechnology.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>,
 Jingjing Wu <jingjing.wu@intel.com>,
 Praveen Shetty <praveen.shetty@intel.com>, Wei Hu <weh@microsoft.com>,
 Devendra Singh Rawat <dsinghrawat@marvell.com>,
 Alok Prasad <palok@marvell.com>, Rosen Xu <rosen.xu@altera.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>,
 Marat Khalili <qm2k21@gmail.com>
Subject: [PATCH v2 4/6] build: remove private FOREACH_SAFE definitions
Date: Tue,  1 Dec 2026 17:05:04 -0800
Message-ID: <20261202011153.3255223-5-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202011153.3255223-1-stephen@networkplumber.org>
References: <20260917172116.660120-1-stephen@networkplumber.org>
 <20261202011153.3255223-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nine files carried their own copy of LIST_FOREACH_SAFE,
SLIST_FOREACH_SAFE or TAILQ_FOREACH_SAFE, because glibc does not
provide them. They all now get the macros from rte_queue.h, so drop
the private copies.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c  | 7 -------
 drivers/common/sxe2/sxe2_osal.h           | 8 +-------
 drivers/net/intel/iavf/iavf_vchnl.c       | 8 +-------
 drivers/net/intel/idpf/idpf_osdep.h       | 7 -------
 drivers/net/netvsc/hn_ethdev.c            | 8 +-------
 drivers/net/nfp/nfp_mtr.c                 | 8 +-------
 drivers/net/qede/qede_filter.c            | 8 +-------
 drivers/raw/ifpga/base/opae_intel_max10.c | 8 +-------
 lib/bpf/bpf_validate_debug.c              | 9 +--------
 9 files changed, 7 insertions(+), 64 deletions(-)

diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
index c79c044a2a..f270291467 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
@@ -41,13 +41,6 @@
 #include "dpaa2_hw_dpio.h"
 #include <mc/fsl_dpmng.h>
 
-#ifndef TAILQ_FOREACH_SAFE
-#define	TAILQ_FOREACH_SAFE(var, head, field, tvar)			\
-	for ((var) = TAILQ_FIRST((head));				\
-	    (var) && ((tvar) = TAILQ_NEXT((var), field), 1);		\
-	    (var) = (tvar))
-#endif
-
 #define NUM_HOST_CPUS RTE_MAX_LCORE
 
 RTE_EXPORT_INTERNAL_SYMBOL(dpaa2_io_portal)
diff --git a/drivers/common/sxe2/sxe2_osal.h b/drivers/common/sxe2/sxe2_osal.h
index 9f0ee73b5a..fccc7d35e7 100644
--- a/drivers/common/sxe2/sxe2_osal.h
+++ b/drivers/common/sxe2/sxe2_osal.h
@@ -12,6 +12,7 @@
 #include <stdbool.h>
 
 #include <rte_common.h>
+#include <rte_queue.h>
 #include <rte_cycles.h>
 #include <rte_malloc.h>
 #include <rte_ether.h>
@@ -24,13 +25,6 @@
 #define BIT_WORD(nr)      ((nr) / __BITS_PER_LONG)
 #define BIT_MASK(nr)      (1UL << ((nr) % __BITS_PER_LONG))
 
-#ifndef TAILQ_FOREACH_SAFE
-#define TAILQ_FOREACH_SAFE(var, head, field, tvar) \
-	for ((var) = TAILQ_FIRST((head)); \
-		(var) && ((tvar) = TAILQ_NEXT((var), field), 1); \
-		(var) = (tvar))
-#endif
-
 #define upper_32_bits(n) ((uint32_t)(((n) >> 16) >> 16))
 #define lower_32_bits(n) ((uint32_t)((n) & 0xffffffff))
 
diff --git a/drivers/net/intel/iavf/iavf_vchnl.c b/drivers/net/intel/iavf/iavf_vchnl.c
index 64ca93c20b..61744d2094 100644
--- a/drivers/net/intel/iavf/iavf_vchnl.c
+++ b/drivers/net/intel/iavf/iavf_vchnl.c
@@ -12,6 +12,7 @@
 #include <inttypes.h>
 #include <rte_byteorder.h>
 #include <rte_common.h>
+#include <rte_queue.h>
 #include <rte_os_shim.h>
 
 #include <rte_debug.h>
@@ -52,13 +53,6 @@ static struct iavf_event_handler event_handler = {
 	.fd = {-1, -1},
 };
 
-#ifndef TAILQ_FOREACH_SAFE
-#define TAILQ_FOREACH_SAFE(var, head, field, tvar) \
-	for ((var) = TAILQ_FIRST((head)); \
-		(var) && ((tvar) = TAILQ_NEXT((var), field), 1); \
-	(var) = (tvar))
-#endif
-
 static void
 iavf_dev_reset_event_handle(struct iavf_event_element *elem)
 {
diff --git a/drivers/net/intel/idpf/idpf_osdep.h b/drivers/net/intel/idpf/idpf_osdep.h
index d209c8b96f..bc94dddedb 100644
--- a/drivers/net/intel/idpf/idpf_osdep.h
+++ b/drivers/net/intel/idpf/idpf_osdep.h
@@ -343,13 +343,6 @@ idpf_hweight32(u32 num)
 #define LIST_ENTRY_TYPE(type)	   LIST_ENTRY(type)
 #endif
 
-#ifndef LIST_FOREACH_SAFE
-#define LIST_FOREACH_SAFE(var, head, field, tvar)			\
-	for ((var) = LIST_FIRST((head));				\
-	    (var) && ((tvar) = LIST_NEXT((var), field), 1);		\
-	    (var) = (tvar))
-#endif
-
 #ifndef LIST_FOR_EACH_ENTRY_SAFE
 #define LIST_FOR_EACH_ENTRY_SAFE(pos, temp, head, entry_type, list)	\
 	LIST_FOREACH_SAFE(pos, head, list, temp)
diff --git a/drivers/net/netvsc/hn_ethdev.c b/drivers/net/netvsc/hn_ethdev.c
index 5dc91f9503..708ddf2448 100644
--- a/drivers/net/netvsc/hn_ethdev.c
+++ b/drivers/net/netvsc/hn_ethdev.c
@@ -17,6 +17,7 @@
 
 #include <rte_ethdev.h>
 #include <rte_memcpy.h>
+#include <rte_queue.h>
 #include <rte_string_fns.h>
 #include <rte_memzone.h>
 #include <rte_devargs.h>
@@ -41,13 +42,6 @@
 #include "hn_nvs.h"
 #include "ndis.h"
 
-#ifndef LIST_FOREACH_SAFE
-#define LIST_FOREACH_SAFE(var, head, field, tvar)			\
-	for ((var) = LIST_FIRST((head));				\
-	    (var) && ((tvar) = LIST_NEXT((var), field), 1);		\
-	    (var) = (tvar))
-#endif
-
 /* Spinlock for netvsc_shared_data */
 static rte_spinlock_t netvsc_shared_data_lock = RTE_SPINLOCK_INITIALIZER;
 
diff --git a/drivers/net/nfp/nfp_mtr.c b/drivers/net/nfp/nfp_mtr.c
index 4833ebd881..a89214d6e3 100644
--- a/drivers/net/nfp/nfp_mtr.c
+++ b/drivers/net/nfp/nfp_mtr.c
@@ -7,18 +7,12 @@
 
 #include <rte_alarm.h>
 #include <rte_malloc.h>
+#include <rte_queue.h>
 #include <rte_mtr_driver.h>
 
 #include "flower/nfp_flower_representor.h"
 #include "nfp_logs.h"
 
-#ifndef LIST_FOREACH_SAFE
-#define	LIST_FOREACH_SAFE(var, head, field, tvar)			\
-	for ((var) = LIST_FIRST((head));				\
-	    (var) && ((tvar) = LIST_NEXT((var), field), 1);		\
-	    (var) = (tvar))
-#endif
-
 #define NFP_MAX_POLICY_CNT             NFP_MAX_MTR_CNT
 #define NFP_MAX_PROFILE_CNT            NFP_MAX_MTR_CNT
 
diff --git a/drivers/net/qede/qede_filter.c b/drivers/net/qede/qede_filter.c
index cecb58c997..799cd535f7 100644
--- a/drivers/net/qede/qede_filter.c
+++ b/drivers/net/qede/qede_filter.c
@@ -8,17 +8,11 @@
 #include <rte_tcp.h>
 #include <rte_sctp.h>
 #include <rte_errno.h>
+#include <rte_queue.h>
 #include <rte_flow_driver.h>
 
 #include "qede_ethdev.h"
 
-#ifndef SLIST_FOREACH_SAFE
-#define	SLIST_FOREACH_SAFE(var, head, field, tvar)			\
-	for ((var) = SLIST_FIRST((head));				\
-	    (var) && ((tvar) = SLIST_NEXT((var), field), 1);		\
-	    (var) = (tvar))
-#endif
-
 /* VXLAN tunnel classification mapping */
 const struct _qede_udp_tunn_types {
 	uint16_t rte_filter_type;
diff --git a/drivers/raw/ifpga/base/opae_intel_max10.c b/drivers/raw/ifpga/base/opae_intel_max10.c
index 58c884a8d8..1a4db13671 100644
--- a/drivers/raw/ifpga/base/opae_intel_max10.c
+++ b/drivers/raw/ifpga/base/opae_intel_max10.c
@@ -4,15 +4,9 @@
 
 #include "opae_intel_max10.h"
 #include <libfdt.h>
+#include <rte_queue.h>
 #include "opae_osdep.h"
 
-#ifndef TAILQ_FOREACH_SAFE
-#define TAILQ_FOREACH_SAFE(var, head, field, tvar) \
-	for ((var) = TAILQ_FIRST((head)); \
-		(var) && ((tvar) = TAILQ_NEXT((var), field), 1); \
-	(var) = (tvar))
-#endif
-
 int max10_sys_read(struct intel_max10_device *dev,
 	unsigned int offset, unsigned int *val)
 {
diff --git a/lib/bpf/bpf_validate_debug.c b/lib/bpf/bpf_validate_debug.c
index 7a751bbcb3..945a0c5c7f 100644
--- a/lib/bpf/bpf_validate_debug.c
+++ b/lib/bpf/bpf_validate_debug.c
@@ -10,19 +10,12 @@
 #include <rte_bpf_validate_debug.h>
 #include <rte_errno.h>
 #include <rte_per_lcore.h>
+#include <rte_queue.h>
 
 #include <errno.h>
 #include <stddef.h>
 #include <stdlib.h>
 
-#ifndef LIST_FOREACH_SAFE
-/* We need this macro which neither Linux nor EAL for Linux include yet. */
-#define	LIST_FOREACH_SAFE(var, head, field, tvar)			\
-	for ((var) = LIST_FIRST((head));				\
-	    (var) && ((tvar) = LIST_NEXT((var), field), 1);		\
-	    (var) = (tvar))
-#endif
-
 #define EVENT_ARRAY_LENGTH RTE_BPF_VALIDATE_DEBUG_EVENT_END
 
 struct rte_bpf_validate_debug_point {
-- 
2.53.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E46606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IkoAq1af
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1E10C42DC5;
	Sat,  5 Dec 2026 07:26:49 +0100 (CET)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 25A6742D76
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:43 +0100 (CET)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so918856b3a.3
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796452001;
 x=1797056801; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CEIB5OTK0qNsGmA8c1WEdzJiwTfZAwg2sEH7jb8uCoY=;
 b=IkoAq1af5sJWYCTiH9pSg/ecNpk/7DUuYTZfm9L3y3aw2Da/QG2zTP9mEuT/2L95ew
 fOZ575sXSyvCDlqhQ8R0Msy+b/le5NtcyjFAmIMnZ/LI9d+Juz+LlgySRx5HvQjVSnc4
 9yrG0SaKK2vIIvS8RQNf9aZV4fsRRv2h70ymNe58W/vHD+Yzs7ljvRt9fVjj9+GUKx1b
 qebdVUKYz/dz2bqbyB6FVWZv001Z/F2RvWT/faZ4kGkJ3kmMG+o5uapbG0L/wPhgy8C+
 L7OXsBIvDjZ6vzlBkkgti2K405uItl5nAlNMQKFjRK0k3s2fahkAB/vN0maRHxWgBOaz
 H+pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796452001; x=1797056801;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CEIB5OTK0qNsGmA8c1WEdzJiwTfZAwg2sEH7jb8uCoY=;
 b=kvWe42OT4QyfE4/fIYVbXa2eBP0aPR0oH+7GJffpSlN+1b3LIwbM4cppyDKnbOSjF2
 4LI7wtiQ3VMXNYGxgx28SIOE+7XQ9I5UpS8j5iUV7XPu3PLl3ImvXKMPA/sCfDcWN2a5
 iOZPlRunPCguyezGnu23bwJ6Lphz0tBrWH2DkUiBvLFRt0NFxtSLY04gSWxIkxW8fNVt
 ARgKQLdjOoluqoT8LdBPq7DqXmoMO0tfmAtKbAluvQ51OdzT2Gn9wB85VLDzBB4+L9Md
 kt1L3tbCy2ub+YAZc1QmDcvwovSvskOv2amsqppPPYD6TND5fP58q1EymY7xB7toi0lE
 9QzA==
X-Gm-Message-State: AB4q+uFClFqIDkK7mxG6ExUeaconHjQ/lYcviscnstkRZk0NPcBX1Rke
 NMNVq0ziqdTHIb8sJqBdfouptgxkcQ013JLUy5e5Wo5AftYH5KE5tTmDG674pva78bdQfb2/JZR
 qzUptUAA=
X-Gm-Gg: AZFdTZfqmoESl0FbpleUZ8B5OhfGlaFrRO1YpecUpEyO8OS4/AGwB2m41NRhug6EMdV
 Cwv6NYIB2Qlqo/LsWlqKtTRJTkMyqYi9IS3axfWTcdwf1C430swAlejPMvjJhpaXrEPw1PT+nQW
 fFAv3b6k7uvH8xUtt4YDpPTHiV3nL4rWENbRTSeV+Ogrdk8EyKcdJPQqIcp+iTUcOXzck4Bw7pv
 68yFiGpQXRAgoQAObZXR/xKjt0YEAMD21i/kCzqDW8uh/6YYvR7s0tTIUb2Z0YIlTJXklD+2EpQ
 FqnCBXvTKW3xTqX2CjOkQj6ZNdVjblgZq36Kpy561hD8XiqDxPusz8zt0LH02XCS70QCT/Xwtk5
 HW5qGcRO1G5cnu/0n/45UqOQhm4gEFdYP6uxcNVsaTIRXfbrSO4lF8nEdSxQxNsq4QM9ube3xs4
 1eEXJNtP1kPyaAE9jUheviOQCOrr9vcrhOzBDyteo0yZV7mL13BfhY5UDm2SK6SFCyKQ3DDqjMB
 81xysKo1ZdwddThQY+Qc2nKOoo+3lC5aLGIrg17EdbqEF1k1DDBFCdrz7PRs8qt08eC9InoE5lp
 8p3dsTpy0ITa3TsD2mlHs1IiNMc2scPyXsj/uXIWF6T+QS6kdSAoK+g9YrV3WqSAiA0B
X-Received: by 2002:a17:90b:4f8f:b0:3ac:bfa7:b079 with SMTP id
 98e67ed59e1d1-3b5e0537856mr3525004a91.7.1796452001541; 
 Fri, 04 Dec 2026 22:26:41 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:41 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Ashwin Sekhar T K <asekhar@marvell.com>,
 Pavan Nikhilesh <pbhagavatula@marvell.com>
Subject: [PATCH v4 58/68] mempool/cnxk: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:35 -0800
Message-ID: <20261205062551.19553-59-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205062551.19553-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205062551.19553-1-stephen@networkplumber.org>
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

Both handlers use atoi(), which cannot report an error, so a malformed
value is silently taken as zero. For max_pools that then gets clamped up
to the minimum, and for halo_ena zero is a valid setting, so neither was
rejected.

Since the handlers can now fail, propagate the rte_kvargs_process()
return value instead of discarding it.

halo_ena is a boolean, so drop its handler and use
rte_kvargs_handle_bool() on a bool. A bare "halo_ena" now enables it,
and the usual spellings are accepted.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/mempool/cnxk/cnxk_mempool.c | 37 +++++++++++++----------------
 1 file changed, 16 insertions(+), 21 deletions(-)

diff --git a/drivers/mempool/cnxk/cnxk_mempool.c b/drivers/mempool/cnxk/cnxk_mempool.c
index f1cdf9cbb5..e5f1b9491b 100644
--- a/drivers/mempool/cnxk/cnxk_mempool.c
+++ b/drivers/mempool/cnxk/cnxk_mempool.c
@@ -2,6 +2,7 @@
  * Copyright(C) 2021 Marvell.
  */
 
+#include <limits.h>
 #include <rte_atomic.h>
 #include <bus_pci_driver.h>
 #include <rte_common.h>
@@ -34,10 +35,14 @@ npa_aura_size_to_u32(uint8_t val)
 static int
 parse_max_pools_handler(const char *key, const char *value, void *extra_args)
 {
+	uint64_t val;
+
 	RTE_SET_USED(key);
-	uint32_t val;
 
-	val = rte_align32pow2(atoi(value));
+	if (rte_kvargs_to_uint(value, 0, INT_MAX, &val) < 0)
+		return -EINVAL;
+
+	val = rte_align32pow2(val);
 	if (val < npa_aura_size_to_u32(NPA_AURA_SZ_128))
 		val = 128;
 	if (val > npa_aura_size_to_u32(NPA_AURA_SZ_1M))
@@ -47,27 +52,14 @@ parse_max_pools_handler(const char *key, const char *value, void *extra_args)
 	return 0;
 }
 
-static int
-parse_halo_ena_handler(const char *key, const char *value, void *extra_args)
-{
-	RTE_SET_USED(key);
-	uint32_t val;
-
-	val = atoi(value);
-	if (val != 0 && val != 1)
-		return -EINVAL;
-
-	*(uint32_t *)extra_args = val;
-	return 0;
-}
-
 static int
 cnxk_mempool_plt_parse_devargs(struct rte_pci_device *pci_dev)
 {
 	uint32_t max_pools = npa_aura_size_to_u32(NPA_AURA_SZ_128);
 	struct rte_devargs *devargs = pci_dev->device.devargs;
 	struct rte_kvargs *kvlist;
-	uint32_t halo_ena = 0;
+	bool halo_ena = false;
+	int ret;
 
 	if (devargs == NULL)
 		goto null_devargs;
@@ -75,12 +67,15 @@ cnxk_mempool_plt_parse_devargs(struct rte_pci_device *pci_dev)
 	if (kvlist == NULL)
 		goto exit;
 
-	rte_kvargs_process(kvlist, CNXK_NPA_MAX_POOLS_PARAM,
-			   &parse_max_pools_handler, &max_pools);
-	rte_kvargs_process(kvlist, CNXK_NPA_HALO_ENA_PARAM,
-			   &parse_halo_ena_handler, &halo_ena);
+	ret = rte_kvargs_process(kvlist, CNXK_NPA_MAX_POOLS_PARAM,
+				 &parse_max_pools_handler, &max_pools);
+	ret |= rte_kvargs_process_opt(kvlist, CNXK_NPA_HALO_ENA_PARAM,
+				      rte_kvargs_handle_bool, &halo_ena);
 	rte_kvargs_free(kvlist);
 
+	if (ret != 0)
+		goto exit;
+
 null_devargs:
 	roc_idev_npa_maxpools_set(max_pools);
 	roc_idev_npa_halo_ena_set(halo_ena);
-- 
2.53.0


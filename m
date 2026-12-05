Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07EE606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 21:00:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f7RlQH5e
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 42A6542E61;
	Sat,  5 Dec 2026 21:53:34 +0100 (CET)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com
 [209.85.214.180])
 by mails.dpdk.org (Postfix) with ESMTPS id C2903410E6
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:31 +0100 (CET)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f06ff94acfso14053265ad.0
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796504010;
 x=1797108810; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CEIB5OTK0qNsGmA8c1WEdzJiwTfZAwg2sEH7jb8uCoY=;
 b=f7RlQH5eYROWeXsiWbC8TuUNCxK6xhIxCO9XugPLlMO3/kqcb0A+XQ2SSZB2QAgn48
 xLAiTeMs+p4Kzu8scx/bL3gCYkpBlYLn3M2sSU0nhVp+QcpzAfRJCPMtnFl4PmUiP7K8
 txSdfF+uh9pgwGXcIPF+gq/7RYJSxajyFQYOcBwjbmtNKLjDbPOkiGeQI6sFmRzJgIDd
 0epc+ukXnMwUINtHgHXNfZtLzqptmserKgmtvWRt5DSDRSSorQkznQFDL3kzo/PIamNN
 Xk/a0iN47hqH6LjN1EmzGqJSKuaj8bhJeoGu0VjY2ytyuOrHqAezw8G7Gbr66te4Op3B
 VZHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504010; x=1797108810;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CEIB5OTK0qNsGmA8c1WEdzJiwTfZAwg2sEH7jb8uCoY=;
 b=RtXE6iqU4veM1+A47YvLYLykITYcyTkQ9LR2x4XpvLGjtrja7MgVG5ccETjIKSe8CK
 XLbddSKUatRi/am1s8BKxtx2oOV6BfEkxt7QHQbJKJO+Gi9SlgdLvqg9gI1F96dfoJKs
 1lPDlPWjd3poEEG/TrJcFhAKMbGJR2railJzqCg5EUxkkSpppFTJbw2XkFSVoP7YQl8r
 gGPo1hixigrbWD7zqMHGEP5lqd8dmOMQw1lUm9LfCiu4Ndnpta0XvP3+kMQM7PQV2f94
 DfHiuVUWeq816241hDkvsM1pi8/aWXK1Nf0D8JbPyfxzRl3leoCZw9n/4rxtG50gsVpb
 9/pA==
X-Gm-Message-State: AB4q+uFfWEmbkD73VFUwKlaipEfIZrQ4k21voPxeeOXtWw3GngFdzkxR
 Aou2liuaJ1taxAT4FO2iaiVKV/qHojz8/gP66GCjIj+RjUtPqH/v7Gtb7h6u/UnF5d7epqOHFfW
 yWNYZ
X-Gm-Gg: AZFdTZcJ9sjqKdD+Q0/x+ZiNt7dNsRM4TCo5rCs7EHstZ9bYLUvU4Vgbcab0opVZ/GL
 CPOedlLdgiEc+jx0XT3uSL7OSfu2jn8uHWNM5l1iSNXlKtghHh/X1ST3dNAIuCkeGbpNFN2f9Oi
 JORh+yx3RA4HVeL6mIe267jnkh38vP52iDngm4+4qbhn4tPXAuh8uP1sDuTDbcvGoQevGPa+7F4
 sfAc9P9v5o5RgtT50iCnY59J4zatnhoxHC/Dh2/UJf65w5XDvsDjOaAZIrrd+xPxQNW00LA6CTV
 69tzz7iqWdN2CC2YWT8MJfS0eZcWUX5IzIEOL46ju8M/NA5qqmCCiJK8lY3G99gVyXV1atWoN+S
 AkEXgj41SgFSu+1Vv0cycKh04I5UP2ArOKDP0WxwiAq2XTWEx+8aADq/YcV/yrw9WWKFZ5hANoh
 2nT1R0ujJPOQKkddITzBCkjwHaw9fHJ6/z3WZbDtQigWgTdUSwXjOYfbYVsaqYJDbDr/WJguX0L
 H7REAQgIDYMlF2XqJo3R0g81r3hNyjzDJiD+rDaoqkMWuExUeN7lwnqqkFagFGwDLjUIV/+HRxk
 cXTzjEtbmH7drSZP+YVTWxvC7AaOUGafxPY+oaoNj0Js/qdFsAE2f6oIUjI/UNUbykKg
X-Received: by 2002:a17:90b:1809:b0:3a5:c08:4c41 with SMTP id
 98e67ed59e1d1-3b5e069790emr5286327a91.50.1796504010296; 
 Sat, 05 Dec 2026 12:53:30 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:29 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Ashwin Sekhar T K <asekhar@marvell.com>,
 Pavan Nikhilesh <pbhagavatula@marvell.com>
Subject: [PATCH v5 58/68] mempool/cnxk: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:29 -0800
Message-ID: <20261205205221.1131118-59-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205205221.1131118-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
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


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC65606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=O04EZGmu
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 65F9243246;
	Fri, 11 Dec 2026 19:49:34 +0100 (CET)
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com
 [209.85.210.177])
 by mails.dpdk.org (Postfix) with ESMTPS id A212B42D28
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:22 +0100 (CET)
Received: by mail-pf1-f177.google.com with SMTP id
 d2e1a72fcca58-8e0fb8ca55aso673772b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014961;
 x=1797619761; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CEIB5OTK0qNsGmA8c1WEdzJiwTfZAwg2sEH7jb8uCoY=;
 b=O04EZGmulvEjWZ6imyWdZUqCN2VIGh1ZdNtoyT2OyWStl5jc3J4TW6l7jelQUlwOi9
 mKI+y7ytjXAgSVp71tA511NayfqMYcM+9WCT1BWBF7JYWwlzEl5SPtSrM8oYBvG5l42v
 7mubHRC/QRL+SForRXt+MU4AjjGejMsZ0ZCUQBgTyXscMCg7DKpZMmK9R37gKRQb/yjN
 ZRv22W7O1Xd2I0uHU8S5eakE2CBLy/t6ZbKiSstr/ziOFRzl00vy83gPusTJBvKzulYy
 Ey+hfQ4GxRujboER5B+gcmKjJX/daWs/ODgtYIquzl4KxM5/RI2OcPdlEF1CV+T7gUl6
 G2Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014961; x=1797619761;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CEIB5OTK0qNsGmA8c1WEdzJiwTfZAwg2sEH7jb8uCoY=;
 b=zyoeAqxs9OBP3LyYlPCZcpMeAtBSHU+qp8XDeslJdxe075T38YzdLA2am6omLd6hzV
 +FEyDnGmlppnRkz2Kx5IURhexMEK0pY0vfw2qKica4kA76XcT6B8EK0HC64LFT9vY8MZ
 IGyxdMKpOCmrftjwYnt2SVWjylpsBtH+F85jwpcj2uTISknq7ffuJ4RfujLJKHaFhFWs
 vnJXhqiE1DAH3hErhnIWuPllAHO1fRgudpwJyoCXfna0Fl6ljLM6mNFlgf7U1QvXVYKy
 8PINQM1cG1Jb8BKhex8y4cS7yc40/gR/9vxhEfH42QPmczoE1TRpr6ccc9ccC3L9usLq
 hPJA==
X-Gm-Message-State: AB4q+uELNqnkFRRq9daz6iNmcHlH5gGMBULfcROY3DlSvek/WwkDmwsZ
 PH2n4RiVxtasw+SM/zZ/sT3nNA+zHrHBSwk7wJ4PEvAizZzgo7Bz85TJV/Enz8mpXtp0ZioIbIM
 7ZCL6+70=
X-Gm-Gg: AZFdTZdCmwZsdFWo5ong6DZYbuYt8vbOH0p6F2wG3Tmzu27WKSTbqwYI4El3SEfWJub
 9fQ8KfnwengmXlp97/lU+HIkzxPGmeVpnT2n5oC7erBs72+hjAJM/zbYpOgIL80LNMP0fI7gTjL
 yj1/IlyqN197cNG4wY+xOr/2xHbUUcWyxmn0sLy4qsSYu6rl32BGWx23GcJoYPBJhZzqfxhn3Ga
 EOkYgiqpaoVR0ILA61joTTyuS+R734jv2/kDDM/LxdYFJriveGwA4AiCoPzSbIIgFkB9Af6OiSp
 w+tCXZhhF3Z1th0I1BJqgU+BennM/zgVnbXriFQKURXELNN94RspfZtCbRP74Xq8zWVVOcFRQ7+
 IQzIKGKNy91oTntEkeatIPzYERtoGERUtOc2edv2bYa+hFhL7kS6I6z01JVN2o+J01I7sMK63Qg
 1x+t/y6vPLDCastN9iyhsXwXzrYm9auU/ylgTVASfxLPf6tFTNmUVdu9s+7TdCl2I7DqOgrW7zo
 RhWVQa76IE/SwvX60xlzJ8DVKHoHzsWM0Y2DNWoBXJ3zLdAMrGOrKTPWaYyGtBexeAoeQFZ/JGc
 CCQoGeZVxPLRN0x5cMk2Qa7fER4Vz7+dCvxxwGR3wlO0sYvV42ulMcweN5q5gbLYZZW+c64arCN
 9MqglhEzBCm/sDQ==
X-Received: by 2002:a17:90b:5188:b0:3b1:8380:a9a0 with SMTP id
 98e67ed59e1d1-3b8ba7d74c2mr2870982a91.46.1797014961132; 
 Fri, 11 Dec 2026 10:49:21 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:20 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Ashwin Sekhar T K <asekhar@marvell.com>,
 Pavan Nikhilesh <pbhagavatula@marvell.com>
Subject: [PATCH v7 59/69] mempool/cnxk: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:14 -0800
Message-ID: <20261211184829.1063545-60-stephen@networkplumber.org>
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


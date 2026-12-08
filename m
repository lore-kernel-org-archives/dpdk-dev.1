Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C27606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=swrzgVcB
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E782342EE0;
	Wed,  9 Dec 2026 00:05:14 +0100 (CET)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com
 [209.85.214.176])
 by mails.dpdk.org (Postfix) with ESMTPS id 026CA42EC7
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:13 +0100 (CET)
Received: by mail-pl1-f176.google.com with SMTP id
 d9443c01a7336-2f041f88577so2343395ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771111;
 x=1797375911; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CEIB5OTK0qNsGmA8c1WEdzJiwTfZAwg2sEH7jb8uCoY=;
 b=swrzgVcBtUFRaIn44yr4zYHKMJH0XAWPjwO1tAw4RJ8m1R+F3g/0NR8/XmHZz96J6t
 uNgfFtDcT81eErTMEvwlHNJ2jJ9KdOCuLb2O9PKFLTh1CLNLuU+lEpUTh9umSm6J/RSz
 YOhVBIHuV8Bbdgz8tK2Ipfu1+0QS6Qm25V4rBpvyCQP/0NJ7BkbTffn3bKsd4ShSARk3
 RwoIbhunqidvJYGSnJ9u0lWWLixah55u5w0JlgjKabC0QIezGBK6RQb/rLb1Zo8or1Z0
 /HGt1/lNJKQUvPUi2LrLX80P1ib/75tWXbRQ6YFGczKVg4WiVgkQbXDNF0qhGByFJaO3
 CqKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771111; x=1797375911;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CEIB5OTK0qNsGmA8c1WEdzJiwTfZAwg2sEH7jb8uCoY=;
 b=uZSw2YpR6zMtPdbzC2nLXwVaB+hLKXLnAXPq/21796MxsMorxZqTQrN1wpXpD0clH9
 IJDxDT5rgfptleSIViIB5ZgtW6QqzLE1oYVpBGizn+4vAZVatnlWYIdIYyoiM60YMhp7
 yEBBW/PPX6Zwiq/rrOeC8KLTSjQBFkXYF7NC6cy48aqwzPmUsWr+wldxVkjqxlXMpLqE
 aRVawKiybAwhrM5C/bik8ZAxABkFIYIQlXjB2Seg6e+QTMcJRMjiJXf3Eptnlp5e6wXW
 EeSARR1dcZLMdeczxACg4ozyuFkSpk5K5Ny1AOuri/WuHGAKuQxK4ZOnFvDUwwfR3l1z
 vdLg==
X-Gm-Message-State: AB4q+uEOU0jTxtCKbvSDlQWCOFvOx3KP5h/VY7Q4/vZI7T/1YeXrElYz
 2I3oXdBr8brk4yBhFGTrNemMACg+yz2Okk40kGswixUF1S4H+GtC4+EcmpwQ0yAxOmfBCKXDEgA
 /Xk7rJU8=
X-Gm-Gg: AZFdTZez7/dTW6cmRAF+NxI7Yc0e3oQ08Gf6Q3fwhz81CFk1kcyGnuSAWFgqNb5Ry+z
 tNgndw1SCcR/vc7SBTBF1WdukNDNC59cdC0V74AEKaQtmWPBrrThKUa9N10wATqPZrQOw/eh1CW
 VZ5RN8kLNBhgOOqiVbIZPdhjV675VdJpvJop+5hQs+EJvqdeX+TzS7voJoeEqNwyIeVa2EFlEZ8
 NiTG5Y6yI1Pf152ariKVarFnSduPQJp9Hhw0465P6e1e+2914lO0QZPUN85h9Bh3pxWi+CGObot
 A79o2OJb0HxC01AQAS0kntCdfq5ieJ9QkNqTfbOOhicpRkO0J5rzMRk2JcidY/GH3LaP1MGIYMt
 RM3xXIzPngU/YNbnJdQvBK53VYfjvtpHT1QFCxgd94zpJAWDPA1tGdkvKPJzwL0P5SxEij2kvZG
 gW7ka+60xneSoHZrpcvBFTm9fV1Zd6fDGEaftCcDTj5oiOZxC7wM3FamY8DRnkaZLY7b0ENqqrU
 nGpmfoVCsuYpfX5kdInF3mMcDnX+07Y0JCwLIK5Q0dsgDI9XyIWWbOpwYzUszoXV0Sxo06PFyFK
 IP7O7VlTVrMOIl747AaHwn8X9OBEdB6+xSg2j6K0gQW86+38m8iF1Ncp/kIlQlzkvPDt
X-Received: by 2002:a17:903:3504:b0:2f0:429a:e3a8 with SMTP id
 d9443c01a7336-2f42c55eb17mr7301745ad.47.1796771111519; 
 Tue, 08 Dec 2026 15:05:11 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.05.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:05:11 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Ashwin Sekhar T K <asekhar@marvell.com>,
 Pavan Nikhilesh <pbhagavatula@marvell.com>
Subject: [PATCH v6 58/68] mempool/cnxk: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:42 -0800
Message-ID: <20261208230338.1352062-59-stephen@networkplumber.org>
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


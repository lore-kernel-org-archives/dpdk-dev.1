Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FCE606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WxkFPa0A
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A53AF40E28;
	Sun, 29 Nov 2026 21:50:56 +0100 (CET)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by mails.dpdk.org (Postfix) with ESMTPS id 6D04540272
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:53 +0100 (CET)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so3060207a91.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985452;
 x=1796590252; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oNdCQf7kn0zQaSfRVXwP9lP37kAelj2DluDvS8syHNQ=;
 b=WxkFPa0AunEgY6ots8lweKZKyr2eW2wgur6T7FZvklUuPjcGUC6JTsgkmdCAyRgZvU
 wFoOsIc6ZgkJuPrPN6/ACYw5ukZhTGV3geN7/Tef9e83ILGz5V2fDOkGHzSc1Fz3iV8N
 b6LWw2uk6bgQLe2mlpgUgqMMyHqJnNuwks0VDyvNUWUcIeHFCRSJN1TLJcq32ymIRp4e
 FT0cDl8Fto5WJc8AupQWSawSoRayafvP8yIftQfkHlib2gPxS72W5/3+GMNW3FRlTHlj
 Jjc9Q7hprSWC2ztXwyRoS4v2PQ9650bd0u0aDQb5SLqbPFNj69Vp6uU6eJ7zrS1WXGRi
 nFRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985452; x=1796590252;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oNdCQf7kn0zQaSfRVXwP9lP37kAelj2DluDvS8syHNQ=;
 b=f8NJ286l1szGoWw9PSkTSWw4amIRH2wKePn3kmGJEyhIAzTqQfCCuUbWAwkOw9z0he
 qErzYwQswhQhf9xmWpVCxqs9baO1YBKK6bS5cmyGjS2B1LW/CKZkmvUd4nc7xWohQmYM
 lsWuqUCZpYP28s1D6zVjc/rH4NpZud2k/861INjnQpCU/cSWBK4c1pEQY2FWrF5AVIzo
 ErBMdkbPzRuDOWGzzPZesJgoiErhsUEkWGDHZDBLhjD3bEK6l0Z7qHsGFx3rOdmrQQD7
 ozURcr0S2ohhFLefpr/7RItIEu8ST7PVw/t1k6ulQZHy2ztU1UnSE5kpRGXqU+b5Uc2m
 HmKA==
X-Gm-Message-State: APuU4Z9p7Kur+tlpuj7JerKUQXKW2GnCa7GZNt80M/ffs90kzK1AaEvY
 kwXtp1Fl3Z68Gh4sFq7WlJT52XBq8ViQaskgCdZZdsYbzR9wdbOUkyp6AuWMVxJlCvj74/tk1ig
 yn3vAz8g=
X-Gm-Gg: AZFdTZfG49CzEwiBtVn94FYliJeFcA1xjluylte+oOSGHcsvCJPf1jm3Tv4W1AIfDNU
 KhBch+0O3CRPdWwP0N8Dc/NfdCHwdUBSv6lzA8KzFl89ApqBFyZLKN1kAE7eD5ooKKFZzLHQZRo
 e4gqsbp660tjwMHeqeDFYQSADzuLYNP4/+CU45P43E/N4cdlqYznOUUZnFiXkioza+6YmNRduCO
 SjsrX9QJgkIiiufVB+yvmbQ08A65fytMT2prk+IybU7pe7Hr6RjStJP5Qbdrxp1BA2nGQke7PVR
 VDwEsw/LJEppbUP4cG7D+hsTfZ2+Cn3o+NtBryboIZ9M1QmtYBJeSgN8VEGFPt6MbfkBgIBYLnx
 HnzC/IUNhnKcekWE3RRqXBiMQsPkc8IhZui6iMsqDA8rdU4lQiGUk7BwK5beZRTmZcAqbASGVfq
 FpjalGptFod1HnpaoymlacO5G7I2cMbVUzhk3Y+4sQ+/E0Q/k393ed+q4j0dViYtBSwNqQh5s21
 J3qqFVWGwERyPg33lQr54+Edi+vbZNfvNRPoK4gyext2R2PtOHyvjXh+zO0lzlN6nNjnoiu33bZ
 rgrV5/tnA32s+wUxF5UqCZ/V5dnwHabRHtZrR2srFj10zmrr5/D76NvcntT788i3k/JK
X-Received: by 2002:a17:90b:5887:b0:3a0:4668:4cb0 with SMTP id
 98e67ed59e1d1-3b41c95ecf5mr31592514a91.47.1795985451874; 
 Sun, 29 Nov 2026 12:50:51 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:51 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@nxp.com>
Subject: [PATCH 28/45] bus/fslmc: remove unused VFIO helpers
Date: Sun, 29 Nov 2026 12:49:13 -0800
Message-ID: <20261129205006.1440292-29-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129205006.1440292-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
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

The IO IOVA conversion helpers and rte_fslmc_vfio_mem_dmaunmap()
have no caller. The dpaa2 drivers use the DMA map path and the
generic conversion helpers.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/bus/fslmc/bus_fslmc_driver.h |  8 -------
 drivers/bus/fslmc/fslmc_vfio.c       | 36 ----------------------------
 2 files changed, 44 deletions(-)

diff --git a/drivers/bus/fslmc/bus_fslmc_driver.h b/drivers/bus/fslmc/bus_fslmc_driver.h
index 2e2fbd67e6..2ed17f3b08 100644
--- a/drivers/bus/fslmc/bus_fslmc_driver.h
+++ b/drivers/bus/fslmc/bus_fslmc_driver.h
@@ -127,8 +127,6 @@ struct rte_dpaa2_object {
 
 int
 rte_fslmc_vfio_mem_dmamap(uint64_t vaddr, uint64_t iova, uint64_t size);
-int
-rte_fslmc_vfio_mem_dmaunmap(uint64_t iova, uint64_t size);
 
 /**
  * A structure describing a DPAA2 driver.
@@ -143,8 +141,6 @@ struct rte_dpaa2_driver {
 
 int
 rte_fslmc_vfio_mem_dmamap(uint64_t vaddr, uint64_t iova, uint64_t size);
-int
-rte_fslmc_vfio_mem_dmaunmap(uint64_t iova, uint64_t size);
 __rte_internal
 uint64_t
 rte_fslmc_cold_mem_vaddr_to_iova(void *vaddr,
@@ -158,10 +154,6 @@ rte_fslmc_mem_vaddr_to_iova(void *vaddr);
 __rte_internal
 __rte_hot void *
 rte_fslmc_mem_iova_to_vaddr(uint64_t iova);
-uint64_t
-rte_fslmc_io_vaddr_to_iova(void *vaddr);
-void *
-rte_fslmc_io_iova_to_vaddr(uint64_t iova);
 
 /**
  * Register a DPAA2 driver.
diff --git a/drivers/bus/fslmc/fslmc_vfio.c b/drivers/bus/fslmc/fslmc_vfio.c
index 8b5c2b637a..466e688c62 100644
--- a/drivers/bus/fslmc/fslmc_vfio.c
+++ b/drivers/bus/fslmc/fslmc_vfio.c
@@ -1060,36 +1060,6 @@ rte_fslmc_mem_iova_to_vaddr(uint64_t iova)
 	return rte_fslmc_cold_mem_iova_to_vaddr(iova, 0);
 }
 
-uint64_t
-rte_fslmc_io_vaddr_to_iova(void *vaddr)
-{
-	struct fslmc_dmaseg *dmaseg = NULL;
-	uint64_t va = (uint64_t)vaddr;
-
-	TAILQ_FOREACH(dmaseg, &fslmc_iosegs, next) {
-		if ((va >= dmaseg->vaddr) &&
-			va < dmaseg->vaddr + dmaseg->size)
-			return dmaseg->iova + va - dmaseg->vaddr;
-	}
-
-	return RTE_BAD_IOVA;
-}
-
-void *
-rte_fslmc_io_iova_to_vaddr(uint64_t iova)
-{
-	struct fslmc_dmaseg *dmaseg = NULL;
-
-	TAILQ_FOREACH(dmaseg, &fslmc_iosegs, next) {
-		if ((iova >= dmaseg->iova) &&
-			iova < dmaseg->iova + dmaseg->size)
-			return (void *)((uintptr_t)dmaseg->vaddr
-				+ (uintptr_t)(iova - dmaseg->iova));
-	}
-
-	return NULL;
-}
-
 static void
 fslmc_memevent_cb(enum rte_mem_event type, const void *addr,
 	size_t len, void *arg __rte_unused)
@@ -1193,12 +1163,6 @@ rte_fslmc_vfio_mem_dmamap(uint64_t vaddr, uint64_t iova, uint64_t size)
 	return fslmc_map_dma(vaddr, iova, size);
 }
 
-int
-rte_fslmc_vfio_mem_dmaunmap(uint64_t iova, uint64_t size)
-{
-	return fslmc_unmap_dma(0, iova, size);
-}
-
 int
 fslmc_vfio_dmamap(void)
 {
-- 
2.53.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1404606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uOItY4IK
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CE66940FDE;
	Sun, 29 Nov 2026 21:51:14 +0100 (CET)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by mails.dpdk.org (Postfix) with ESMTPS id 281C240E4B
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:51:11 +0100 (CET)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3b413997581so6811113a91.2
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985469;
 x=1796590269; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7unJFR7MkVBb1h16Gi90F82QJSbbILR+khq91eLBy2E=;
 b=uOItY4IKLG9av2IA/hQlwEpuMsFlfiFvVg/kjg4tIJFLenBANa+xxqvvvnR6ZmJeHK
 aXcUAWapbZMzHx79sNyVjcN/6aYFfYM490kjUwhusMErQKqJ3jpzOOUjAeCI4JVE6YEp
 5uPzDvh5eAxOeRMmxgpl2gwfaStEiwqpDrQX/vVk8fO5mi1LVjUt4lqUCs2h/q3ChhUF
 XrEnXzpgOttvPz5BHx6MNZ+8uwbo1/t7rEPPCQf2iJooEEK5XsW93jCkeBIxApPgTmyA
 wBlhyq5wBzbeFD46t+YtyRr+6nJ/ovURUgH/CPwyLrGd/bzHK2Auorf8JrpzLOSkko2v
 9f4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985469; x=1796590269;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7unJFR7MkVBb1h16Gi90F82QJSbbILR+khq91eLBy2E=;
 b=NgGa3Uql10ec/EXCz0lS8z5+fpdGrFtMsrB2mLCutSDWzIOHiJSMKmPlg2CAcU8kk/
 nqpeDwuN/ZQuDx5TlJo5bm/W1g8Yv2Pz0YKHZMK7FaDUZsCVdPF89mgg8H3W/dtsgQCA
 1qDNVsWaJizw3bZ47uz4pA4sDn107wEdx0lZ77d0T5qNcBw7Eq3w2gJz+uWrO8MbqZsw
 xHZ41Ii1s/tUT6ab1KInmj8BgtXrV33/QZmeQiCcCjl1M17E6EGQXF7s/hqav3NLBJ8w
 0zAqcmYGhkHzv8NegrCdZ8j6JQvkVWmhBYi9Vpa/CXeX7DQI9/rnZdvLzY5fKSWnj22+
 NqSg==
X-Gm-Message-State: APuU4Z9VS5XouXEkpMOdZ/p41ID3TIeiaShV+7+bg/FUqM87cC3mplnv
 b04K3PK9IntFOoKjz0uP4BDqdWNftJm7j3Lj1sVMzmC6T8B157sW8f28ZY3mByj4jU/FFt5I7PR
 I04cz
X-Gm-Gg: AZFdTZes6UVOuTAPKE6Ukxi/Jzg+s/hUjsN7Me21ED2B5KJAtQ3mOWWCdZ/oPDkvo82
 iNdIwUh0BCijL6/IhVTvq3Qse1z2gzPdqGCSdjjzT2ZFe4wc5cgexKxzT9VbSQa8E+0wIfKXqWI
 iyfWvRmEeuE5z3dveCkIJOfb5coXJ9XNQmj6eSUJtFgG6hxVMTSSz5pryJQhmx1D7b92AYRQPVP
 Wg+lySZ9zVEpoauFlNIYwCCuAHYq7vwu9rl1NY1AgnLaXSJDt3JpDZYOLy52/tHWUd3DJBTcHya
 XJvkRq8simogjx2plAUbfL8D4c4XHXeYHPXiW5ZTJT0j/OD+SFLyHIyIQTt9psmYESZY4SHztSk
 ixVRJkikwl2eeKd1kOxzE/k2+TIdX0Pm510TZEvMhUOvi6N9RHtTI2bujOfs4CWGA47dEVVyB5Z
 o5robbaoZDm52J+vgv9gztsbVtCH0dBIeobnRNg1HFl7aJznQTSJUx13XO9ScIQH7rNpN9QD2M6
 l6LE9PEDxiD7JinIU5/acfVn00b15B51wDpfk/zNmh9yQbi+z4Um74Y3I06I+txdwfXC4oWhbRd
 uDHlsk7n5PPHfZvjZZcPVaQedNpJHNXsUlr73grT5+AILjXa2zgpzplo1BIn5stBl6aO
X-Received: by 2002:a17:90b:164a:b0:3b5:a3:442f with SMTP id
 98e67ed59e1d1-3b500a34654mr15009854a91.41.1795985469502; 
 Sun, 29 Nov 2026 12:51:09 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.51.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:51:08 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@nxp.com>
Subject: [PATCH 41/45] bus/fslmc: make internal helpers static
Date: Sun, 29 Nov 2026 12:49:26 -0800
Message-ID: <20261129205006.1440292-42-stephen@networkplumber.org>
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

dpaa2_dpio_intr_deinit() and rte_fslmc_cold_mem_iova_to_vaddr() are
each used only in the file that defines them.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/bus/fslmc/bus_fslmc_driver.h     | 3 ---
 drivers/bus/fslmc/fslmc_vfio.c           | 2 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c | 2 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.h | 2 --
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h  | 3 ---
 5 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/bus/fslmc/bus_fslmc_driver.h b/drivers/bus/fslmc/bus_fslmc_driver.h
index 2ed17f3b08..f5da0987e7 100644
--- a/drivers/bus/fslmc/bus_fslmc_driver.h
+++ b/drivers/bus/fslmc/bus_fslmc_driver.h
@@ -145,9 +145,6 @@ __rte_internal
 uint64_t
 rte_fslmc_cold_mem_vaddr_to_iova(void *vaddr,
 	uint64_t size);
-void *
-rte_fslmc_cold_mem_iova_to_vaddr(uint64_t iova,
-	uint64_t size);
 __rte_internal
 __rte_hot uint64_t
 rte_fslmc_mem_vaddr_to_iova(void *vaddr);
diff --git a/drivers/bus/fslmc/fslmc_vfio.c b/drivers/bus/fslmc/fslmc_vfio.c
index 466e688c62..988ff7e07a 100644
--- a/drivers/bus/fslmc/fslmc_vfio.c
+++ b/drivers/bus/fslmc/fslmc_vfio.c
@@ -1024,7 +1024,7 @@ rte_fslmc_cold_mem_vaddr_to_iova(void *vaddr,
 	return RTE_BAD_IOVA;
 }
 
-void *
+static void *
 rte_fslmc_cold_mem_iova_to_vaddr(uint64_t iova,
 	uint64_t size)
 {
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
index c4c4f16080..254ae8f56e 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.c
@@ -279,7 +279,7 @@ int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, int threshold,
 	return 0;
 }
 
-void dpaa2_dpio_intr_deinit(struct dpaa2_dpio_dev *dpio_dev)
+static void dpaa2_dpio_intr_deinit(struct dpaa2_dpio_dev *dpio_dev)
 {
 	int ret;
 
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
index 6681f5ffdc..55caf35595 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_dpio.h
@@ -55,8 +55,6 @@ __rte_internal
 int dpaa2_dpio_intr_init(struct dpaa2_dpio_dev *dpio_dev, int threshold,
 			 int timeout, bool build_epoll);
 
-void dpaa2_dpio_intr_deinit(struct dpaa2_dpio_dev *dpio_dev);
-
 /* pin a DPIO's MSI IRQ to the calling lcore's core (rx-queue interrupt mode) */
 __rte_internal
 void dpaa2_dpio_affine_intr_to_core(int32_t dpio_id);
diff --git a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
index a122e599f0..d58b3ad490 100644
--- a/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
+++ b/drivers/bus/fslmc/portal/dpaa2_hw_pvt.h
@@ -487,9 +487,6 @@ dpaa2_mem_va_to_iova_check(void *va, uint64_t size)
 
 #define DPAA2_VADDR_TO_IOVA_AND_CHECK(_vaddr, size) \
 	dpaa2_mem_va_to_iova_check(_vaddr, size)
-#define DPAA2_IOVA_TO_VADDR_AND_CHECK(_iova, size) \
-	rte_fslmc_cold_mem_iova_to_vaddr(_iova, size)
-
 static inline
 int check_swp_active_dqs(uint16_t dpio_index)
 {
-- 
2.53.0


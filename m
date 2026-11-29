Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BF4606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J0GLpNsE
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 149F240B8D;
	Sun, 29 Nov 2026 21:50:28 +0100 (CET)
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com
 [209.85.215.176])
 by mails.dpdk.org (Postfix) with ESMTPS id A567A40A7F
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:26 +0100 (CET)
Received: by mail-pg1-f176.google.com with SMTP id
 41be03b00d2f7-cdb9f760337so5145231a12.0
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985425;
 x=1796590225; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SaTHwxJlPqeYyb76vXZDtEtMCELIwh3akthmK6pL7wE=;
 b=J0GLpNsE3v0uJ94HB943R5iyTfaCKmxiTBzuEyYu7LX9mMa/S26rym3H8pJ7r7WVbK
 4iqEf8rMhVVpWqoaq/RSSmay+8fFS3GvfK3YJv2hmY2CMxA5pE3R7sbrzP66aKQ9oVwC
 Z/tLXVnq09ZUSZc3uwzk5N6eC8kcMWWMYqEpb6L/t1Nxp6bvFZdX5SAgGLwFmPFqxqAl
 KkIgin7hjy5e3Pwq3E4YfjNKXhLPZXozRXPEIIAbPT+rZYbAvId8AYSLl2PlF3FakIX8
 8zHyaqPsrAbuLOsckstatzJB/1TTYJLZWEFYFT6zwik1h7sMwpMhWxbiYqcip8DyVRaS
 fmTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985425; x=1796590225;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SaTHwxJlPqeYyb76vXZDtEtMCELIwh3akthmK6pL7wE=;
 b=KdIGscsvWYoAyW96Padb34QYtHkug+l7+zmkVwPn78IxJZZzERiIz533/KtufArP+F
 1xMrD5brGqIUTEMIY2nVi7zqhQ7M311GV7xyBjDrWoBfwFUVs9xzCrxoWa4EfWDE8omX
 UveRkspO6scBuj+mxDmLC80DTh/qCF+ueDVKi5vzzPDc42yZIapIUMe4Zgb3Qeaj90RR
 2UHiuxGBfdv/Dh6ZOnekTObB3YbK09ztKIioQnX1raehAuiy0E0IXHaggtf5YmNdB0hc
 H4oBb0RwS4WM2nJTJPjq8ZIU4spEDDFDhH5zvxKmFo6YRR15/mH5Qnox3nSbdliyE0Pp
 XVAw==
X-Gm-Message-State: APuU4Z+iP+2Bi9fGjIk1C0moGKNBS0HxP7YPzMSoqr+k9t1hX256hqUV
 oB0shSoQ98ROtE6X+c5aKGHD2XxopfYnjx3iMUyhYt9sP2lh7sYn6dkAWhIHu4a2GLNRLjSF0OF
 bncIBuYU=
X-Gm-Gg: AZFdTZfgq4lAVGDoW4hvS9AMhzDxaadp40oxE/0Xe+SYHV9awqACpb+Cw2MqUA81Lme
 bH+KXxjJq3pk2/qj7waGkssmh6ibwRCsQ9aTscbboT6FM8YaIamV3stOSrkx9k5bQgXdYRBZEjG
 ++lbPOq8SZqoZHYRVt6QxWQznwii4oXPl7PhJoLc70eQ9yGjsjZGN9/tM0VHPf9czSqmVlR9wkb
 U87SQsPtFZ8G1ZULqd2uABRn5uWrdXynvZNI0cahOU7PZvBEBJwVrcVv9/lKpNH398nA9gcnj8g
 exbk+WNmuzVHDDiQJvLnrAESTkU4sy3+6HNXnms8XwzlFCNuir41aV8PK767r+SQtOK3AnmgW5l
 mZUOyFbaBBiP3bKIF9f/95S+wsft7BrCYUiCcb1F1Kag6KcMMUuxOq8Or4SKn4XLZVrjWb9hfYC
 pZbPx8npJ/OaqIoB6/t9k7HNpv7dQ1EmE/SHqAzREhtzX2613SmkkVqN1xLkHgl0odENHvR+Y/O
 a/2MgCSsL/Oq2vq+QK+Byh8iLYm3Bx+/TdOk6hnoW0kVRvGBuJUnM2KRv7GJ7ZLinv0SWt87M5r
 Cf/h818KNiKgbqo87GLmb+LyGtTr6nnSH3o4TFf6/FooT5lu1aeOir9TW9OkxiMnlWZuCSGF7BQ
 UDsdd0NZLxSdVOg==
X-Received: by 2002:a17:90b:3e81:b0:3a8:337d:228a with SMTP id
 98e67ed59e1d1-3b41c7bc57cmr20565695a91.6.1795985425061; 
 Sun, 29 Nov 2026 12:50:25 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:24 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Nipun Gupta <nipun.gupta@amd.com>, Nikhil Agarwal <nikhil.agarwal@amd.com>,
 Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@nxp.com>, Rosen Xu <rosen.xu@altera.com>,
 Tomasz Duszynski <tduszynski@marvell.com>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH 11/45] bus: do not export unused driver unregister functions
Date: Sun, 29 Nov 2026 12:48:56 -0800
Message-ID: <20261129205006.1440292-12-stephen@networkplumber.org>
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

None of the bus driver unregister functions are called. Drivers
register themselves through the RTE_PMD_REGISTER_* macros at load
time and are never unregistered, and rte_bus_unregister() has no
caller either.

Drop the internal exports. The functions themselves are kept as the
counterparts of the register functions.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/bus/cdx/bus_cdx_driver.h           | 1 -
 drivers/bus/cdx/cdx.c                      | 1 -
 drivers/bus/dpaa/bus_dpaa_driver.h         | 1 -
 drivers/bus/dpaa/dpaa_bus.c                | 1 -
 drivers/bus/fslmc/bus_fslmc_driver.h       | 1 -
 drivers/bus/fslmc/fslmc_bus.c              | 1 -
 drivers/bus/ifpga/bus_ifpga_driver.h       | 1 -
 drivers/bus/ifpga/ifpga_bus.c              | 1 -
 drivers/bus/platform/bus_platform_driver.h | 1 -
 drivers/bus/platform/platform.c            | 1 -
 drivers/bus/uacce/bus_uacce_driver.h       | 1 -
 drivers/bus/uacce/uacce.c                  | 1 -
 drivers/bus/vdev/bus_vdev_driver.h         | 1 -
 drivers/bus/vdev/vdev.c                    | 1 -
 lib/eal/common/eal_common_bus.c            | 1 -
 lib/eal/include/bus_driver.h               | 1 -
 16 files changed, 16 deletions(-)

diff --git a/drivers/bus/cdx/bus_cdx_driver.h b/drivers/bus/cdx/bus_cdx_driver.h
index 01684466ed..5c6aa528f4 100644
--- a/drivers/bus/cdx/bus_cdx_driver.h
+++ b/drivers/bus/cdx/bus_cdx_driver.h
@@ -192,7 +192,6 @@ int rte_cdx_vfio_bm_disable(struct rte_cdx_device *dev);
  *   A pointer to a rte_cdx_driver structure describing the driver
  *   to be unregistered.
  */
-__rte_internal
 void rte_cdx_unregister(struct rte_cdx_driver *driver);
 
 #ifdef __cplusplus
diff --git a/drivers/bus/cdx/cdx.c b/drivers/bus/cdx/cdx.c
index ee8f24e67e..779f912b38 100644
--- a/drivers/bus/cdx/cdx.c
+++ b/drivers/bus/cdx/cdx.c
@@ -367,7 +367,6 @@ rte_cdx_register(struct rte_cdx_driver *driver)
 }
 
 /* unregister a driver */
-RTE_EXPORT_INTERNAL_SYMBOL(rte_cdx_unregister)
 void
 rte_cdx_unregister(struct rte_cdx_driver *driver)
 {
diff --git a/drivers/bus/dpaa/bus_dpaa_driver.h b/drivers/bus/dpaa/bus_dpaa_driver.h
index 4aed83f84d..02b75b54ff 100644
--- a/drivers/bus/dpaa/bus_dpaa_driver.h
+++ b/drivers/bus/dpaa/bus_dpaa_driver.h
@@ -195,7 +195,6 @@ void rte_dpaa_driver_register(struct rte_dpaa_driver *driver);
  *	A pointer to a rte_dpaa_driver structure describing the driver
  *	to be unregistered.
  */
-__rte_internal
 void rte_dpaa_driver_unregister(struct rte_dpaa_driver *driver);
 
 /**
diff --git a/drivers/bus/dpaa/dpaa_bus.c b/drivers/bus/dpaa/dpaa_bus.c
index cbbeb927fe..5146a40f2e 100644
--- a/drivers/bus/dpaa/dpaa_bus.c
+++ b/drivers/bus/dpaa/dpaa_bus.c
@@ -558,7 +558,6 @@ rte_dpaa_driver_register(struct rte_dpaa_driver *driver)
 }
 
 /* un-register a dpaa bus based dpaa driver */
-RTE_EXPORT_INTERNAL_SYMBOL(rte_dpaa_driver_unregister)
 void
 rte_dpaa_driver_unregister(struct rte_dpaa_driver *driver)
 {
diff --git a/drivers/bus/fslmc/bus_fslmc_driver.h b/drivers/bus/fslmc/bus_fslmc_driver.h
index ead9d6613c..80782a4a88 100644
--- a/drivers/bus/fslmc/bus_fslmc_driver.h
+++ b/drivers/bus/fslmc/bus_fslmc_driver.h
@@ -184,7 +184,6 @@ void rte_fslmc_driver_register(struct rte_dpaa2_driver *driver);
  *   A pointer to a rte_dpaa2_driver structure describing the driver
  *   to be unregistered.
  */
-__rte_internal
 void rte_fslmc_driver_unregister(struct rte_dpaa2_driver *driver);
 
 /** Helper for DPAA2 device registration from driver (eth, crypto) instance */
diff --git a/drivers/bus/fslmc/fslmc_bus.c b/drivers/bus/fslmc/fslmc_bus.c
index e40fe59c7c..da7b7f3a67 100644
--- a/drivers/bus/fslmc/fslmc_bus.c
+++ b/drivers/bus/fslmc/fslmc_bus.c
@@ -662,7 +662,6 @@ rte_fslmc_driver_register(struct rte_dpaa2_driver *driver)
 }
 
 /*un-register a fslmc bus based dpaa2 driver */
-RTE_EXPORT_INTERNAL_SYMBOL(rte_fslmc_driver_unregister)
 void
 rte_fslmc_driver_unregister(struct rte_dpaa2_driver *driver)
 {
diff --git a/drivers/bus/ifpga/bus_ifpga_driver.h b/drivers/bus/ifpga/bus_ifpga_driver.h
index 66ef5daf0f..b90a9f42a4 100644
--- a/drivers/bus/ifpga/bus_ifpga_driver.h
+++ b/drivers/bus/ifpga/bus_ifpga_driver.h
@@ -115,7 +115,6 @@ void rte_ifpga_driver_register(struct rte_afu_driver *driver);
  *   A pointer to a rte_afu_driver structure describing the driver
  *   to be unregistered.
  */
-__rte_internal
 void rte_ifpga_driver_unregister(struct rte_afu_driver *driver);
 
 #define RTE_PMD_REGISTER_AFU(nm, afudrv)\
diff --git a/drivers/bus/ifpga/ifpga_bus.c b/drivers/bus/ifpga/ifpga_bus.c
index 79d1c3778f..8f08f82340 100644
--- a/drivers/bus/ifpga/ifpga_bus.c
+++ b/drivers/bus/ifpga/ifpga_bus.c
@@ -48,7 +48,6 @@ void rte_ifpga_driver_register(struct rte_afu_driver *driver)
 }
 
 /* un-register a fpga bus based driver */
-RTE_EXPORT_INTERNAL_SYMBOL(rte_ifpga_driver_unregister)
 void rte_ifpga_driver_unregister(struct rte_afu_driver *driver)
 {
 	rte_bus_remove_driver(&rte_ifpga_bus, &driver->driver);
diff --git a/drivers/bus/platform/bus_platform_driver.h b/drivers/bus/platform/bus_platform_driver.h
index 1a55c729db..5fc23bb256 100644
--- a/drivers/bus/platform/bus_platform_driver.h
+++ b/drivers/bus/platform/bus_platform_driver.h
@@ -145,7 +145,6 @@ void rte_platform_register(struct rte_platform_driver *pdrv);
  * @param pdrv
  *   A pointer to a rte_platform_driver structure describing driver to be unregistered.
  */
-__rte_internal
 void rte_platform_unregister(struct rte_platform_driver *pdrv);
 
 #ifdef __cplusplus
diff --git a/drivers/bus/platform/platform.c b/drivers/bus/platform/platform.c
index b122d9545f..c65a04287a 100644
--- a/drivers/bus/platform/platform.c
+++ b/drivers/bus/platform/platform.c
@@ -39,7 +39,6 @@ rte_platform_register(struct rte_platform_driver *pdrv)
 	rte_bus_add_driver(&platform_bus, &pdrv->driver);
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(rte_platform_unregister)
 void
 rte_platform_unregister(struct rte_platform_driver *pdrv)
 {
diff --git a/drivers/bus/uacce/bus_uacce_driver.h b/drivers/bus/uacce/bus_uacce_driver.h
index 4b84d9ead8..c72f6762b3 100644
--- a/drivers/bus/uacce/bus_uacce_driver.h
+++ b/drivers/bus/uacce/bus_uacce_driver.h
@@ -232,7 +232,6 @@ void rte_uacce_register(struct rte_uacce_driver *driver);
  *   A pointer to a rte_uacce_driver structure describing the driver to be
  *   unregistered.
  */
-__rte_internal
 void rte_uacce_unregister(struct rte_uacce_driver *driver);
 
 /**
diff --git a/drivers/bus/uacce/uacce.c b/drivers/bus/uacce/uacce.c
index 99a6fb314d..5d027f4bc4 100644
--- a/drivers/bus/uacce/uacce.c
+++ b/drivers/bus/uacce/uacce.c
@@ -522,7 +522,6 @@ rte_uacce_register(struct rte_uacce_driver *driver)
 	rte_bus_add_driver(&uacce_bus, &driver->driver);
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(rte_uacce_unregister)
 void
 rte_uacce_unregister(struct rte_uacce_driver *driver)
 {
diff --git a/drivers/bus/vdev/bus_vdev_driver.h b/drivers/bus/vdev/bus_vdev_driver.h
index d3e60d4902..8f902884da 100644
--- a/drivers/bus/vdev/bus_vdev_driver.h
+++ b/drivers/bus/vdev/bus_vdev_driver.h
@@ -115,7 +115,6 @@ void rte_vdev_register(struct rte_vdev_driver *driver);
  *   A pointer to a rte_vdev_driver structure describing the driver
  *   to be unregistered.
  */
-__rte_internal
 void rte_vdev_unregister(struct rte_vdev_driver *driver);
 
 #define RTE_PMD_REGISTER_VDEV(nm, vdrv)\
diff --git a/drivers/bus/vdev/vdev.c b/drivers/bus/vdev/vdev.c
index 02d719a44d..a201d74c91 100644
--- a/drivers/bus/vdev/vdev.c
+++ b/drivers/bus/vdev/vdev.c
@@ -60,7 +60,6 @@ rte_vdev_register(struct rte_vdev_driver *driver)
 }
 
 /* unregister a driver */
-RTE_EXPORT_INTERNAL_SYMBOL(rte_vdev_unregister)
 void
 rte_vdev_unregister(struct rte_vdev_driver *driver)
 {
diff --git a/lib/eal/common/eal_common_bus.c b/lib/eal/common/eal_common_bus.c
index 067e7a8b67..b7cbca2ea6 100644
--- a/lib/eal/common/eal_common_bus.c
+++ b/lib/eal/common/eal_common_bus.c
@@ -46,7 +46,6 @@ rte_bus_register(struct rte_bus *bus)
 	EAL_LOG(DEBUG, "Registered [%s] bus.", rte_bus_name(bus));
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(rte_bus_unregister)
 void
 rte_bus_unregister(struct rte_bus *bus)
 {
diff --git a/lib/eal/include/bus_driver.h b/lib/eal/include/bus_driver.h
index fa4d711a90..0677bc5879 100644
--- a/lib/eal/include/bus_driver.h
+++ b/lib/eal/include/bus_driver.h
@@ -452,7 +452,6 @@ RTE_INIT_PRIO(businitfn_ ##nm, BUS) \
  *   A pointer to a rte_bus structure describing the bus
  *   to be unregistered.
  */
-__rte_internal
 void rte_bus_unregister(struct rte_bus *bus);
 
 /**
-- 
2.53.0


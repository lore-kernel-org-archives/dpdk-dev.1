Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B28E606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 08:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JUfs4ebN
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 48FE240631;
	Thu, 17 Dec 2026 09:16:35 +0100 (CET)
Received: from mail-dy1-x132e.google.com (mail-dy1-x132e.google.com
 [IPv6:2607:f8b0:4864:20::132e])
 by mails.dpdk.org (Postfix) with ESMTPS id 20EA340420
 for <dev@dpdk.org>; Thu, 17 Dec 2026 09:16:34 +0100 (CET)
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38a2a394335so576967eec.1
 for <dev@dpdk.org>; Thu, 17 Dec 2026 00:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797495392; x=1798100192; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CWowrjaDdvoNIBajIEPv7ua8A5u3scMNPxKHyZpF0ws=;
 b=JUfs4ebN8gczwEFc89dnv8nufJLa5m55NbWNiwevVTGQSNiipF5DoePGebRB3P9L3R
 6sZoNJbn3dRdQpcBL0ObOuU7k8KsNlctIVrU+v24WSWxPuB1XXFRVv/QDs2pNkcTamiB
 yRowOE874EERbnfr3vStClKMfMWRwTgx+peN5ms/r/5qLTw81etbQyUQ7THn5hIx8yn6
 ug2no8W6LPJ3HMlqEyvxLcQbgGBvR1qdHLiKH/V0FZWcPawBvXIZXevzHAXjl6te5kl7
 a8Cbxl43elhpmyNrHAOnG4P4LHTVNdlyvuzACOiTbhz3jou9NlQ+uvXEBRCpl/5mK2MV
 7DaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797495392; x=1798100192;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CWowrjaDdvoNIBajIEPv7ua8A5u3scMNPxKHyZpF0ws=;
 b=vXNtQwbfbtkQ9QbEDJbGAJQx9odFOG2yB5U0KViBnvB2fbUDQiPivZSWZXrTixZ3V/
 Hsxv5W4s9KVaFn2PzYjjRiutYTB84uOPGFlMvv5gj/sy+csAYiqzbSnWrkAuJQFgLJmo
 X0zsp0OI0QRnEHBic1rcMioPQV9bCIcYIrYdfl1AVcyVSPdlFPL59wsO6xR1GwdtKeGJ
 n2FZDltySH4vhfR00AxwwHR1H2nBIKnwmB7+OObdjzH6lgmkVjrEizKdINbVOUe4ig9B
 TwbgNMiwD+4zP0+9h8apcZFDKmN8AyNRcI2ZFEAEBq+XgKYgIQ8jcQzoRUmfpZ6JJWd0
 eqjg==
X-Gm-Message-State: AB4q+uFSynvFIAnwtrAf5QiALepSIHYMssI6cFozujy0q25ROAEzZTM3
 TDmqwWPoFNxi+HWQxVGjW1AkPiznQ4gNWThi9AOCROiNmM2BalXTUg2+QWY5IMiwrro=
X-Gm-Gg: AZFdTZfNmQ+L8it4zjGfVan8yy02rCDihaBBXGRKbkc8oOLYofOn6OENxzt7MTvt8+R
 49w+ihUfOqJGHtFA6YSbBxL0i0gakNlOxGKBUphYP4L+TTaV10z1LPkEgF77xyGwA2uG4wigPMQ
 9ZyhClYklJI50RjxIMkAN/0gYEvPmPk+F7CLMl47cFQgBxzozGrjDdrC+NUf4SJIk8W2fpzIGwk
 1kJ70lSPWOiKs5nIbrIK0FwFRVM56EMigvPgWBgtzii10ulCZQJPmYOgTh/CquejiMixKqRn3Gh
 o4NwsMsBCLSlazcEshFgpSC4ZIIyeHdY2JqgnQXJyZTKllCevyMTLv8l8tUPG8MJGVOQDvp11yj
 9s+e1gUIniZRUP9+3JhP2EXb452nNRF8Nz06+jE3QKelxrXiUGBrJ0YAwJAgSva7Q/6Al8od9ZE
 YAQhr7i/V37MCrIezNx44fnBUQbPmYtyllOqtT52S8OKvy2tjz1xJDKObPR/BDUWuNh+ES2OZ8a
 4GsK165UzSa7SEdWS/LTNMqytvKXyiKjpjc+s2FdY8fvB9o+1tZA3aD9KQil9UlIcpWy7AOiSZJ
 Z2Ou7p4MCFxaBoUEGIuzcrks7EkNKNyZtXg4PreXxa412eJeIK4gVaKVpgSTm4dTuU8G2/R97oP
 jbYQRbBJ2FgvHpdbcm4K1xwmHMH06sxuPytxHTN0/0isuvSDiIXBww1TZ/9nMBw6bdR4LH2f7Lj
 cd7lVJCFwyxGbFDi+A1ddRPWavafEo
X-Received: by 2002:a05:7300:7244:b0:38a:42e6:fa9 with SMTP id
 5a478bee46e88-38a7264fa1dmr1183752eec.27.1797495392356; 
 Thu, 17 Dec 2026 00:16:32 -0800 (PST)
Received: from
 runnervm5g69j.x4bj4itynosevhbe4vv11xkrfg.phxx.internal.cloudapp.net
 ([20.172.37.238]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a3cf81sm17546629eec.20.2026.12.17.00.16.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 00:16:31 -0800 (PST)
From: Girish Kumar <2girishkumar@gmail.com>
To: thomas@monjalon.net, bruce.richardson@intel.com, chenbox@nvidia.com,
 nipun.gupta@amd.com, shaibran@amazon.com, evgenys@amazon.com,
 amitbern@amazon.com, atrwajee@amazon.com
Cc: dev@dpdk.org,
	stephen@networkplumber.org
Subject: [PATCH v4 2/2] bus/pci: request write-combining on FreeBSD
Date: Thu, 17 Dec 2026 08:16:29 +0000
Message-ID: <20261217081629.2442-3-2girishkumar@gmail.com>
In-Reply-To: <20261217081629.2442-1-2girishkumar@gmail.com>
References: <20261215032818.2489-1-2girishkumar@gmail.com>
 <20261217081629.2442-1-2girishkumar@gmail.com>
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Linux, the BARs of drivers flagged with RTE_PCI_DRV_WC_ACTIVATE are
mapped through resourceN_wc when the kernel provides it, with a
fallback to resourceN. On FreeBSD the flag is ignored and every BAR is
mapped uncached, so ENA LLQ runs without write-combining (WC).

Do the same on FreeBSD: for such drivers, map the BAR with the
NIC_UIO_MAP_WC() offset first, and fall back to the plain offset if
nic_uio refuses it (non-prefetchable BAR, WC disabled, or nic_uio too
old to know the flag). The offset used is recorded, so secondary
processes get the same mapping. Drivers without the flag are
unchanged, and no user configuration is needed.

With ENA LLQ on a single core, testpmd txonly goes from 378k to 818k
pps with 64B packets and from 365k to 711k pps with 1500B packets.

Signed-off-by: Girish Kumar <2girishkumar@gmail.com>
---
 doc/guides/nics/ena.rst                |  9 ++++-
 doc/guides/rel_notes/release_27_03.rst |  8 ++++
 drivers/bus/pci/bsd/pci.c              | 53 +++++++++++++++++++++-----
 drivers/bus/pci/meson.build            |  2 +-
 4 files changed, 60 insertions(+), 12 deletions(-)

diff --git a/doc/guides/nics/ena.rst b/doc/guides/nics/ena.rst
index d829e885..8d1f23f8 100644
--- a/doc/guides/nics/ena.rst
+++ b/doc/guides/nics/ena.rst
@@ -201,14 +201,19 @@ Prerequisites
    the PCI to the device, before the DMA is even triggered. For proper work
    kernel PCI driver must support write-combining (WC).
    In DPDK ``igb_uio`` it must be enabled by loading module with
-   ``wc_activate=1`` flag (example below). However, mainline's vfio-pci
-   driver in kernel doesn't have WC support yet (planned to be added).
+   ``wc_activate=1`` flag (example below). On FreeBSD, ``nic_uio`` enables
+   WC automatically. Mainline's vfio-pci driver in kernel doesn't have
+   WC support yet (planned to be added).
    If vfio-pci is used user should follow `AWS ENA PMD documentation
    <https://github.com/amzn/amzn-drivers/tree/master/userspace/dpdk/README.md>`_.
 
 #. For ``igb_uio``:
    Insert ``igb_uio`` kernel module using the command ``modprobe uio; insmod igb_uio.ko wc_activate=1``
 
+#. For FreeBSD ``nic_uio``:
+   Load the module as described in :ref:`freebsd_gsg_loading_nic_uio`.
+   No WC specific configuration is needed.
+
 #. For ``vfio-pci``:
    Insert ``vfio-pci`` kernel module using the command ``modprobe vfio-pci``
    Please make sure that ``IOMMU`` is enabled in your system,
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813fa..847ad670 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,14 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Added write-combining support to the FreeBSD PCI bus.**
+
+  On FreeBSD, the PCI bus now asks ``nic_uio`` for a write-combining mapping
+  of the BARs of drivers flagged with ``RTE_PCI_DRV_WC_ACTIVATE``, as on Linux,
+  and falls back to an uncached mapping if it is refused.
+  ``nic_uio`` grants it for prefetchable memory BARs only.
+  This enables ENA Low Latency Queues on FreeBSD without configuration.
+
 
 Removed Items
 -------------
diff --git a/drivers/bus/pci/bsd/pci.c b/drivers/bus/pci/bsd/pci.c
index 2d29f8d2..1533baf4 100644
--- a/drivers/bus/pci/bsd/pci.c
+++ b/drivers/bus/pci/bsd/pci.c
@@ -38,10 +38,13 @@
 #include <rte_string_fns.h>
 #include <rte_debug.h>
 #include <rte_devargs.h>
+#include <rte_eal_paging.h>
+#include <rte_errno.h>
 
 #include <eal_export.h>
 #include "eal_filesystem.h"
 #include "private.h"
+#include "nic_uio.h"
 
 /**
  * @file
@@ -159,14 +162,20 @@ pci_uio_map_resource_by_index(struct rte_pci_device *dev, int res_idx,
 {
 	int fd;
 	char *devname;
-	void *mapaddr;
+	void *mapaddr = NULL;
 	uint64_t offset;
-	uint64_t pagesz;
 	struct pci_map *maps;
+	bool wc_activate = false;
+
+	if (dev->device.driver != NULL) {
+		const struct rte_pci_driver *pdrv =
+			RTE_BUS_DRIVER(dev->device.driver, *pdrv);
+
+		wc_activate = (pdrv->drv_flags & RTE_PCI_DRV_WC_ACTIVATE) != 0;
+	}
 
 	maps = uio_res->maps;
 	devname = uio_res->path;
-	pagesz = sysconf(_SC_PAGESIZE);
 
 	/* allocate memory to keep path */
 	maps[map_idx].path = rte_malloc(NULL, strlen(devname) + 1, 0);
@@ -184,18 +193,44 @@ pci_uio_map_resource_by_index(struct rte_pci_device *dev, int res_idx,
 		goto error;
 	}
 
-	/* if matching map is found, then use it */
-	offset = res_idx * pagesz;
-
 	/*
 	 * Use baseaddr as a hint to avoid mapping resources
 	 * where malloc(3) et al. usually make allocations.
 	 * This reduces mapping conflicts in secondary processes
 	 * that make memory allocations before initializing EAL.
 	 */
-	mapaddr = pci_map_resource((void *)rte_eal_get_baseaddr(),
-			fd, (off_t)offset,
-			(size_t)dev->mem_resource[res_idx].len, 0);
+	if (wc_activate) {
+		/*
+		 * As on Linux, try a write-combining mapping first.
+		 * nic_uio refuses it with EINVAL for BARs that are not
+		 * prefetchable memory, when disabled, or when it is too
+		 * old to know the flag: use an uncached mapping then.
+		 */
+		offset = NIC_UIO_MAP_WC(res_idx);
+		mapaddr = rte_mem_map((void *)rte_eal_get_baseaddr(),
+				(size_t)dev->mem_resource[res_idx].len,
+				RTE_PROT_READ | RTE_PROT_WRITE,
+				RTE_MAP_SHARED, fd, offset);
+		if (mapaddr == NULL) {
+			if (rte_errno == EINVAL)
+				PCI_LOG(DEBUG, "%s BAR %d: no write-combining, fall back to uncached mapping",
+					devname, res_idx);
+			else
+				PCI_LOG(INFO, "%s BAR %d cannot be mapped with write-combining (%s), fall back to uncached mapping",
+					devname, res_idx,
+					rte_strerror(rte_errno));
+		} else {
+			PCI_LOG(DEBUG, "%s BAR %d mapped with write-combining",
+				devname, res_idx);
+		}
+	}
+
+	if (mapaddr == NULL) {
+		offset = NIC_UIO_MAP_OFFSET(res_idx);
+		mapaddr = pci_map_resource((void *)rte_eal_get_baseaddr(),
+				fd, (off_t)offset,
+				(size_t)dev->mem_resource[res_idx].len, 0);
+	}
 	close(fd);
 	if (mapaddr == NULL)
 		goto error;
diff --git a/drivers/bus/pci/meson.build b/drivers/bus/pci/meson.build
index fede114d..bdffae3d 100644
--- a/drivers/bus/pci/meson.build
+++ b/drivers/bus/pci/meson.build
@@ -20,7 +20,7 @@ if is_freebsd
             'pci_common_uio.c',
             'bsd/pci.c',
     )
-    includes += include_directories('bsd')
+    includes += include_directories('bsd', '../../../kernel/freebsd/nic_uio')
 endif
 if is_windows
     sources += files(
-- 
2.47.3


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207E5606A684
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 17:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fP7Un2OL
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4B298400D9;
	Mon, 14 Dec 2026 18:39:52 +0100 (CET)
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com
 [209.85.222.178])
 by mails.dpdk.org (Postfix) with ESMTPS id CA778400D2
 for <dev@dpdk.org>; Mon, 14 Dec 2026 18:39:50 +0100 (CET)
Received: by mail-qk1-f178.google.com with SMTP id
 af79cd13be357-9495c633eb5so213117585a.1
 for <dev@dpdk.org>; Mon, 14 Dec 2026 09:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797269989; x=1797874789; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l4yT2wQjmtb4zf1ccTpu4DXOcKOIUq54NtQnHJnMzoA=;
 b=fP7Un2OLMgwHCh78nlyIpusg4ZVeOobQv3udPd6fD9WK5deAZZJkGIlIjMySWrkh4V
 jf+9WVDZBpBatsnCI1IvJWUMOhV3NvO1vIxBRD/sQ0aoXxUmu1ZH/9YCMvriVFnEgxEE
 DmSjsOHJboZ4CCxdqtVNvxfYw4jUdHERhBkjrCTB1alKP5vsNyZ5A9jlPMI+V83wv7hC
 0HTsS9cYmOHUnAw3pKNxFkQSdQFIzagK5P9SfTPGZt8ofQPBRoRD2DQovqoOcGNpRmLm
 GRfKho5RrJu0mh6MXe8Qkyr6hoykbTPhHfWwVqm1R70aEIFjvlT+CIFQDlzxz/1PeCxS
 Fubg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797269989; x=1797874789;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l4yT2wQjmtb4zf1ccTpu4DXOcKOIUq54NtQnHJnMzoA=;
 b=ggH3XCOZIDmBleL59Q8nDxfI6FnEJW0+4u2GrA0PFY3/KttiV6cMYWEv9V7sLTIX68
 26Xp834ATXP38gjCwl/q8SRI/qPss8w5wK33Q+GbGQPJP9H+TtLc5jy4A3ZTKw28tbmA
 TAO6oup7Qok6SxxS4GzqNQ7SGqIeWGpaEb1o9btqiS+/anEPDQXj7f8v0+eKTWscEl6H
 Lr4gCYQElQyjzU8UiIj1WWt4yhBQlmKsyHQWjE00NsO65A9CgTHAXzPGpo3X39gUQWXV
 G90DF7Hp47G7VDGQwPu8okSsCa93YeDUtL2J+FMyU29iEhvlWVshCuV1j/+LuyS3Pjge
 CMjA==
X-Gm-Message-State: APuU4Z/ZypXylTXF8ouuw3rGGcwPQP/PFxxJH1wpsohxnBujC5dESoTN
 9MA4Iq/8nAxwdqiL/wSXUbUBIBYafxpXwETydRBL6gz10S1uU54YAXqM+zMbWJXk
X-Gm-Gg: AZFdTZfpf13zgem2XfIshMdWQLUKhpRSjdA5iSdJf6NPCZrzu+QiJxkwsqfUBbMTIti
 pf1n3nsJ57nF4wpMVg4x8wWiDJxPkdD0XquXMomdPnRGAe0cRyFraiB3bwg6GXkpR7KHvDEwk4J
 RrhrVNyJbebB0T4IWQZK/KEAFqlWwmcX8+WVOndXn2zWv89qp7W3JqTcksvBJvijgZkakY/TRSG
 P1OQ9flR+nBIeMm9Zzg0JTdg3Qdl8iBuc10CG0TZIpKAdhcPqXcSJ0/3I7Yfo5kobmrSJgXSAGf
 +mgttrlrv7PkLuTcTUUiNQNeetIx9dcFksA7nUPFW4ze05qak2TRvtN2z4Q/LFdFm2AGVqb6Kzh
 JO8ypSM6VdAdJ67k2dTWZWhPXA8rOqBzmzujwIvRyI41O0a500uq01SWr5OPmEhZUU0GSo9cLmx
 yw97W4V7Pec9DgeIEoYcwut8LotUVHzhmbxiajnCKM2Pf+EMVs89jC4PkJX5NekTQ4R3YbOEyJd
 K7/t8LU/S3nZm+6LWDIFRabo76dbfElGRo/Eb9CS4govcMF8MQTqTfiSS64233j1NEYNzMiqXoJ
 bj7z8pBCUwbfiK+ziJUL72OcpgBVplSZsttnX9kKgvZjdf1pfyppF2zUuTfGYqdwdtnykU4D6dA
 1BNL7fcPDpiQOK4nP/qTd/Tancy8O5H7+BjztAvNkdUcH+xX0rkU=
X-Received: by 2002:a05:620a:29d3:b0:93e:e2ec:3bf with SMTP id
 af79cd13be357-94b0031ecbfmr1320714985a.78.1797269989261; 
 Mon, 14 Dec 2026 09:39:49 -0800 (PST)
Received: from ip-10-0-129-7.ec2.internal
 (ec2-3-41-210-112.compute-1.amazonaws.com. [3.41.210.112])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c2e4edc69sm437887185a.36.2026.12.14.09.39.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:39:48 -0800 (PST)
From: Girish Kumar <2girishkumar@gmail.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com
Subject: [PATCH v2] kernel/freebsd/nic_uio: add write-combining for BAR mmap
Date: Mon, 14 Dec 2026 17:39:47 +0000
Message-ID: <20261214173947.2597-1-2girishkumar@gmail.com>
In-Reply-To: <CANxMjWTbntHgVkkDJOaaiebHyiMMtsONUZQOCiiQgd+nyyzwZg@mail.gmail.com>
References: <CANxMjWTbntHgVkkDJOaaiebHyiMMtsONUZQOCiiQgd+nyyzwZg@mail.gmail.com>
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

AWS ENA LLQ (and similar PMDs) need write-combining on the memory BAR
used for descriptor/header push. Linux provides this via igb_uio
wc_activate=1 and resourceN_wc. FreeBSD nic_uio previously mapped BARs
with default attributes only, so LLQ suffered poor PCI push performance.

Add hw.nic_uio.wc_activate and hw.nic_uio.wc_bar_mask (fail-closed
defaults of 0; mask 0 selects no BARs) to enable
VM_MEMATTR_WRITE_COMBINING on selected prefetchable memory BARs via
pmap_change_attr and *memattr in d_mmap, matching FreeBSD ena(4). WC
requires activate != 0, the BAR bit set in the mask, and
PCIM_BAR_MEM_PREFETCH; I/O and non-prefetchable BARs are never remapped.
Compat wrapper for pmap_change_attr void* vs vm_offset_t keyed at
__FreeBSD_version >= 1600016 (FreeBSD src dfb804eb57f1 /
68d2339bc6af). For ENA LLQ both wc_activate=1 and wc_bar_mask=0x4 are
required.

Testing:
Tested on a c5n.xlarge instance running FreeBSD 14.5-RELEASE amd64 with
ENA bound to nic_uio and LLQ active ("Placement policy: Low latency" was
logged in every run). testpmd ran in txonly mode with
--txonly-multi-flow; packets per second were counted at the receiver as
delivered traffic, mean of 3 runs of 30 s each.

Write-combining off vs on (wc_activate=1, wc_bar_mask=0x4):
* 1 core, 1 txq, 64B:   568k -> 818k pps (1.44x)
* 1 core, 1 txq, 1500B: 561k -> 704k pps (1.25x)
* 3 cores, 3 txq: 1.64M -> 1.80M pps (64B), 1.59M -> 1.80M pps (1500B);
  with WC on, 3 cores hit the instance PPS allowance of about 1.8 Mpps.

Signed-off-by: Girish Kumar <2girishkumar@gmail.com>
---
 .mailmap                               |   1 +
 doc/guides/freebsd_gsg/build_dpdk.rst  |  28 ++++++
 doc/guides/nics/ena.rst                |  37 ++++++--
 doc/guides/rel_notes/release_27_03.rst |  11 +++
 kernel/freebsd/nic_uio/nic_uio.c       | 119 +++++++++++++++++++++++--
 5 files changed, 182 insertions(+), 14 deletions(-)

v2: resend via git send-email (v1 was line-wrapped and did not apply); doc wording
    fix.

diff --git a/.mailmap b/.mailmap
index a0096fb9..6171ba6e 100644
--- a/.mailmap
+++ b/.mailmap
@@ -555,6 +555,7 @@ Gerald Rogers <gerald.rogers@intel.com>
 Gerry Gribbon <ggribbon@nvidia.com>
 Ghalem Boudour <ghalem.boudour@6wind.com>
 Gilad Berman <giladb@mellanox.com>
+Girish Kumar <2girishkumar@gmail.com>
 Girish Nandibasappa <girish.nandibasappa@amd.com>
 Gong Deli <gnnnnng@gmail.com>
 Gordon Noonan <gordon.noonan@intel.com>
diff --git a/doc/guides/freebsd_gsg/build_dpdk.rst b/doc/guides/freebsd_gsg/build_dpdk.rst
index 9dafa64e..d48923f7 100644
--- a/doc/guides/freebsd_gsg/build_dpdk.rst
+++ b/doc/guides/freebsd_gsg/build_dpdk.rst
@@ -163,6 +163,34 @@ running kernel prior to running any DPDK application, e.g. using::
 
     kldload nic_uio
 
+Some devices (notably AWS ENA with Low Latency Queues) need write-combining (WC)
+on a PCI memory BAR so that descriptor/header push uses WC/PAT correctly.
+Enable this **before** loading ``nic_uio``. Defaults are fail-closed: both
+tunables default to ``0``, so WC is off and ``wc_bar_mask=0`` selects **no**
+BARs. Non-prefetchable / I/O BARs are never remapped even if their mask bit
+is set::
+
+    kenv hw.nic_uio.wc_activate=1
+    kenv hw.nic_uio.wc_bar_mask=0x4   # required for ENA LLQ (BAR 2)
+    kldload nic_uio
+
+Semantics:
+
+* ``hw.nic_uio.wc_activate`` defaults to ``0`` (global switch, off by default; no WC).
+* ``hw.nic_uio.wc_bar_mask`` defaults to ``0`` (selects no BARs). WC is
+  attempted only when ``wc_activate != 0``, the bit ``(1 << bar)`` is set in
+  the mask, and the BAR is **prefetchable memory**
+  (``PCIM_BAR_MEM_PREFETCH``).
+* I/O BARs and non-prefetchable memory BARs (control/register space such as
+  ENA BAR0) are always rejected. An explicit mask bit cannot WC a
+  non-prefetchable BAR.
+* For AWS ENA LLQ both ``wc_activate=1`` **and** ``wc_bar_mask=0x4`` (BAR 2)
+  are **required**.
+
+These values may also be placed in ``/boot/loader.conf`` before
+``nic_uio_load``. Supported on ``i386`` / ``amd64`` / ``aarch64`` only
+(same arch gate as FreeBSD ``ena(4)``).
+
 .. note::
 
     If the ports to be used are currently bound to a existing kernel driver
diff --git a/doc/guides/nics/ena.rst b/doc/guides/nics/ena.rst
index d829e885..4ce52cf5 100644
--- a/doc/guides/nics/ena.rst
+++ b/doc/guides/nics/ena.rst
@@ -175,18 +175,24 @@ ENA Configuration Parameters
 Building DPDK
 -------------
 
-See :doc:`/linux_gsg/build_dpdk` for instructions.
+See :doc:`/linux_gsg/build_dpdk` for Linux instructions, or
+:doc:`/freebsd_gsg/build_dpdk` when building on FreeBSD.
 
 By default the ENA PMD library will be built into the DPDK library.
 
-For configuring and using UIO and VFIO frameworks,
-please also refer the :doc:`/linux_gsg/index`.
+For configuring and using UIO and VFIO frameworks on Linux,
+please also refer the :doc:`/linux_gsg/index`. On FreeBSD use ``nic_uio``
+as described in the FreeBSD Getting Started Guide.
 
 Supported Operating Systems
 ---------------------------
 
-Any Linux distribution fulfilling the conditions described in
-:doc:`/linux_gsg/sys_reqs` or refer to :doc:`/rel_notes/index`.
+Primary documentation and CI focus is Linux (see
+:doc:`/linux_gsg/sys_reqs` and :doc:`/rel_notes/index`). The ENA PMD also
+builds on FreeBSD; LLQ with write-combining works via the ``nic_uio``
+tunables described under Prerequisites below (see also the FreeBSD GSG
+and `AWS ENA PMD documentation
+<https://github.com/amzn/amzn-drivers/tree/master/userspace/dpdk/README.md>`_).
 
 Prerequisites
 -------------
@@ -194,14 +200,25 @@ Prerequisites
 #. Prepare the system as recommended by DPDK suite.  This includes environment
    variables, hugepages configuration, tool-chains and configuration.
 
-#. ENA PMD can operate with ``vfio-pci`` (*), ``igb_uio``, or ``uio_pci_generic`` driver.
+#. ENA PMD can operate with ``vfio-pci`` (*), ``igb_uio``, or ``uio_pci_generic``
+   on Linux. On FreeBSD, bind with ``nic_uio`` (see FreeBSD GSG); LLQ WC
+   uses the tunables below.
 
    (*) ENAv2 hardware supports Low Latency Queue v2 (LLQv2). This feature
    reduces the latency of the packets by pushing the header directly through
    the PCI to the device, before the DMA is even triggered. For proper work
    kernel PCI driver must support write-combining (WC).
    In DPDK ``igb_uio`` it must be enabled by loading module with
-   ``wc_activate=1`` flag (example below). However, mainline's vfio-pci
+   ``wc_activate=1`` flag (example below). On FreeBSD, enable WC in
+   ``nic_uio`` with **both**::
+
+      kenv hw.nic_uio.wc_activate=1
+      kenv hw.nic_uio.wc_bar_mask=0x4
+
+   before ``kldload nic_uio``. Both ``wc_activate=1`` and
+   ``wc_bar_mask=0x4`` (BAR 2) are **required** for ENA LLQ. Defaults are
+   fail-closed (mask ``0`` selects no BARs); only prefetchable memory BARs
+   are eligible for WC. However, mainline's vfio-pci
    driver in kernel doesn't have WC support yet (planned to be added).
    If vfio-pci is used user should follow `AWS ENA PMD documentation
    <https://github.com/amzn/amzn-drivers/tree/master/userspace/dpdk/README.md>`_.
@@ -209,6 +226,12 @@ Prerequisites
 #. For ``igb_uio``:
    Insert ``igb_uio`` kernel module using the command ``modprobe uio; insmod igb_uio.ko wc_activate=1``
 
+#. For FreeBSD ``nic_uio``:
+   Set ``kenv hw.nic_uio.wc_activate=1`` and
+   ``kenv hw.nic_uio.wc_bar_mask=0x4`` (ENA LLQ BAR 2), then
+   ``kldload nic_uio``. Both tunables are required. See the FreeBSD
+   Getting Started Guide.
+
 #. For ``vfio-pci``:
    Insert ``vfio-pci`` kernel module using the command ``modprobe vfio-pci``
    Please make sure that ``IOMMU`` is enabled in your system,
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813fa..45f67c48 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,17 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **FreeBSD nic_uio: add optional write-combining for PCI BAR mmap (ENA LLQ).**
+
+  Added ``hw.nic_uio.wc_activate`` and ``hw.nic_uio.wc_bar_mask`` tunables so
+  selected **prefetchable** memory BARs can be mapped with
+  ``VM_MEMATTR_WRITE_COMBINING``, matching FreeBSD ``ena(4)`` and Linux
+  ``igb_uio`` ``wc_activate=1``. Defaults are fail-closed (both default to
+  ``0``; mask ``0`` selects no BARs). WC requires activate, a mask bit, and
+  a prefetchable memory BAR; I/O and non-prefetchable BARs are never
+  remapped. For ENA LLQ both ``wc_activate=1`` and ``wc_bar_mask=0x4`` are
+  required.
+
 
 Removed Items
 -------------
diff --git a/kernel/freebsd/nic_uio/nic_uio.c b/kernel/freebsd/nic_uio/nic_uio.c
index 00438928..e205637c 100644
--- a/kernel/freebsd/nic_uio/nic_uio.c
+++ b/kernel/freebsd/nic_uio/nic_uio.c
@@ -19,6 +19,7 @@ __FBSDID("$FreeBSD$");
 #include <dev/pci/pcivar.h> /* For pci_get macros! */
 #include <dev/pci/pcireg.h> /* The softc holds our per-instance data. */
 #include <vm/vm.h>
+#include <vm/pmap.h>
 #include <vm/uma.h>
 #include <vm/vm_object.h>
 #include <vm/vm_page.h>
@@ -31,6 +32,18 @@ __FBSDID("$FreeBSD$");
 static device_t detached_devices[MAX_DETACHED_DEVICES] = {};
 static int num_detached = 0;
 
+/*
+ * Write-combining (WC) for PCI memory BARs (ENA LLQ, etc.).
+ * Fail-closed: both tunables default to 0 (BSS). WC only when
+ * wc_activate != 0, the corresponding wc_bar_mask bit is set, and the
+ * BAR is prefetchable memory (PCIM_BAR_MEM_PREFETCH). Mask 0 selects
+ * no BARs. ENA LLQ requires wc_activate=1 and wc_bar_mask=0x4 (BAR2).
+ */
+static int nic_uio_wc_activate;
+static int nic_uio_wc_bar_mask;
+TUNABLE_INT("hw.nic_uio.wc_activate", &nic_uio_wc_activate);
+TUNABLE_INT("hw.nic_uio.wc_bar_mask", &nic_uio_wc_bar_mask);
+
 struct nic_uio_softc {
 	device_t        dev_t;
 	struct cdev     *my_cdev;
@@ -38,6 +51,7 @@ struct nic_uio_softc {
 	struct resource *bar_res[MAX_BARS];
 	u_long           bar_start[MAX_BARS];
 	u_long           bar_size[MAX_BARS];
+	int              bar_wc[MAX_BARS];
 };
 
 /* Function prototypes */
@@ -87,11 +101,92 @@ DRIVER_MODULE(nic_uio, pci, nic_uio_driver, nic_uio_devclass, nic_uio_modevent,
 DRIVER_MODULE(nic_uio, pci, nic_uio_driver, nic_uio_modevent, 0);
 #endif
 
+/*
+ * Compat: FreeBSD 16+ (>= 1600016) takes void *; 14/15 need vm_offset_t.
+ */
+static inline int
+nic_uio_pmap_change_attr(void *va, vm_size_t len, int mode)
+{
+#if __FreeBSD_version >= 1600016
+	return pmap_change_attr(va, len, mode);
+#else
+	return pmap_change_attr((vm_offset_t)va, len, mode);
+#endif
+}
+
+/* Non-zero if WC should be attempted for this BAR (config dword given). */
+static int
+nic_uio_wc_wanted(unsigned int bar, uint32_t bar_val)
+{
+
+	if (!nic_uio_wc_activate)
+		return 0;
+	if ((nic_uio_wc_bar_mask & (1U << bar)) == 0)
+		return 0;
+	if (PCI_BAR_IO(bar_val))
+		return 0;
+	if ((bar_val & PCIM_BAR_MEM_PREFETCH) == 0)
+		return 0;
+	return 1;
+}
+
+static void
+nic_uio_try_enable_wc(struct nic_uio_softc *sc, unsigned int bar)
+{
+#if defined(__i386) || defined(__amd64) || defined(__aarch64__)
+	int error;
+
+	error = nic_uio_pmap_change_attr(
+	    rman_get_virtual(sc->bar_res[bar]),
+	    rman_get_size(sc->bar_res[bar]),
+	    VM_MEMATTR_WRITE_COMBINING);
+	if (error == 0) {
+		sc->bar_wc[bar] = 1;
+		device_printf(sc->dev_t,
+		    "Enabled write-combining on BAR %u\n", bar);
+	} else {
+		device_printf(sc->dev_t,
+		    "Failed to enable write-combining on BAR %u: %d\n",
+		    bar, error);
+	}
+#else
+	device_printf(sc->dev_t,
+	    "Write-combining not supported on this architecture\n");
+#endif
+}
+
 static int
 nic_uio_mmap(struct cdev *cdev, vm_ooffset_t offset, vm_paddr_t *paddr,
 		int prot, vm_memattr_t *memattr)
 {
+	struct nic_uio_softc *sc = cdev->si_drv1;
+	int i;
+
 	*paddr = offset;
+
+	/*
+	 * Match kernel mapping attribute (PAT aliasing). WC only on arches
+	 * that define VM_MEMATTR_WRITE_COMBINING (ena(4) arch macros).
+	 */
+#if defined(__i386) || defined(__amd64) || defined(__aarch64__)
+	if (sc != NULL) {
+		for (i = 0; i < MAX_BARS; i++) {
+			if (sc->bar_res[i] == NULL || !sc->bar_wc[i])
+				continue;
+			if (offset >= (vm_ooffset_t)sc->bar_start[i] &&
+			    offset < (vm_ooffset_t)(sc->bar_start[i] +
+				sc->bar_size[i])) {
+				*memattr = VM_MEMATTR_WRITE_COMBINING;
+				break;
+			}
+		}
+	}
+#else
+	(void)sc;
+	(void)i;
+	(void)memattr;
+#endif
+
 	return 0;
 }
 
@@ -106,19 +201,27 @@ nic_uio_mmap_single(struct cdev *cdev, vm_ooffset_t *offset, vm_size_t size,
 	 */
 	unsigned bar = *offset/PAGE_SIZE;
 	struct nic_uio_softc *sc = cdev->si_drv1;
+	uint32_t bar_val;
 
 	if (bar >= MAX_BARS)
 		return EINVAL;
 
 	if (sc->bar_res[bar] == NULL) {
 		sc->bar_id[bar] = PCIR_BAR(bar);
+		bar_val = pci_read_config(sc->dev_t, sc->bar_id[bar], 4);
 
-		if (PCI_BAR_IO(pci_read_config(sc->dev_t, sc->bar_id[bar], 4)))
-			sc->bar_res[bar] = bus_alloc_resource_any(sc->dev_t, SYS_RES_IOPORT,
-					&sc->bar_id[bar], RF_ACTIVE);
-		else
-			sc->bar_res[bar] = bus_alloc_resource_any(sc->dev_t, SYS_RES_MEMORY,
-					&sc->bar_id[bar], RF_ACTIVE);
+		if (PCI_BAR_IO(bar_val)) {
+			sc->bar_res[bar] = bus_alloc_resource_any(sc->dev_t,
+					SYS_RES_IOPORT, &sc->bar_id[bar],
+					RF_ACTIVE);
+		} else {
+			sc->bar_res[bar] = bus_alloc_resource_any(sc->dev_t,
+					SYS_RES_MEMORY, &sc->bar_id[bar],
+					RF_ACTIVE);
+			if (sc->bar_res[bar] != NULL &&
+			    nic_uio_wc_wanted(bar, bar_val))
+				nic_uio_try_enable_wc(sc, bar);
+		}
 	}
 	if (sc->bar_res[bar] == NULL)
 		return ENXIO;
@@ -225,8 +328,10 @@ nic_uio_attach(device_t dev)
 		return ENXIO;
 	sc->my_cdev->si_drv1 = sc;
 
-	for (i = 0; i < MAX_BARS; i++)
+	for (i = 0; i < MAX_BARS; i++) {
 		sc->bar_res[i] = NULL;
+		sc->bar_wc[i] = 0;
+	}
 
 	pci_enable_busmaster(dev);
 
-- 
2.47.3


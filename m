Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B8E606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 15:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SxqcaO/l
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id AC172401DC;
	Mon, 14 Dec 2026 16:38:25 +0100 (CET)
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com
 [209.85.215.175])
 by mails.dpdk.org (Postfix) with ESMTPS id 40C35400D2
 for <dev@dpdk.org>; Mon, 14 Dec 2026 16:38:24 +0100 (CET)
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-ce12f7fb764so1299516a12.2
 for <dev@dpdk.org>; Mon, 14 Dec 2026 07:38:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797262702; cv=none;
 d=google.com; s=arc-20260327;
 b=h9jbcV6+Lq4DLTgA4CgvzCF4Rh1/1tm5IP7NuILWKf2x/XGwuDLG4/RG3yj1d3lxa6
 YJnOHbg2GXhJM2NuCGtv9ieICR0ILieozeQh0//BpCex/fwMLyzOpjxhoS6+U5CPLQlU
 VAeAZmJBkesD9cfnYNXV1+Zp3zH2ZYdKTth8Uyku1GUqsDuGQMKp9ErgvamftbZpZIUZ
 q5jwv75/7HaM7eGU65aXk/aKYZ+oNGx+sNV0jidMJm+xoFiFcOt7cCcvdLx2J3pMKl0i
 ChzOW9GAfwHBN1O3igxkBd+Pux4uc1fQIyCdJr6nIQ7yQp2Dwr3rf0HnmPOCRxTNk0FV
 tyyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=B3g1YWpLpoS7F5/fHcT5mMXFCktlD8PBh2QfToZH7b8=;
 fh=Y16Oarajr9wihkM0Po41QU96qNthFbWrhqw9eW2Xt7M=;
 b=IcQw6mdyXQw/5yhn7VvRm6lrAAXhCxNFRYz7HCyCJvUIHYQmsINiJss9hAgF/qMELS
 JMCTUjed17Fwvqd4wmp7DxL7ivGrFFL/ACuVF0q6fnmcBjchzm5QKPOefj8/uPPR6ejt
 PhVuLQxCm9Qq7STCKnyUXu4LDLwsbGNv+6TUnJ0RrT2rPPFauPv141maEM2zIkwG+qdi
 QR/Xemvx8vSD087vl/CE7NF7hUl1tafxhBDl4ZQzonPZqh+u7XpGY3zfyNhq9x/zeN+2
 hmwC9dhu7zdlRHJhKHhG+SwTkeWl8yua7L7f2L3ZSSZ9BZIyTh5ydCMXjtQkOmlwc8sN
 aSow==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797262702; x=1797867502; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=B3g1YWpLpoS7F5/fHcT5mMXFCktlD8PBh2QfToZH7b8=;
 b=SxqcaO/l9dj/QwZD3eE7zz3yFuiT9AYmn9upgEvS/+rY60myGiVOILBD93CXiGIzXf
 UzfgLkWYhmC6NbLEDL9z6s/s4YJkFtbpqIGxZSQCMISa6UwG1Wrrgwy8GsBsobjei7AR
 DtHiWNVEv+2mGdociOB9SlRvdykNam9pAPZxK1OHTfZTDdv09/PmTgw0hLSTJZqq/unL
 qebDZ0048KlmoBxlC9+L4dJkxl7eZRBfT7RcUJtU8ZYRDp++VeY+TCCy623d5bl2C9NL
 srLV6fCaRFlcjRrxDIG71hlcAL7gbYhw6dBAj7k4+JsVgPGujXGJSIXEz8aTwZ89bxsj
 OfAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797262702; x=1797867502;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=B3g1YWpLpoS7F5/fHcT5mMXFCktlD8PBh2QfToZH7b8=;
 b=FLIbnCh1Cw6VTCI5HD54xmmQaN+cF8k+R1Jkzb8e0lK8Au5HoxGLtC0v0/x5tOhcoj
 WCiUDJOrNVZTO+rSLN4moUP+9Ia9rISP26rci+IXBcWT2jT9ngi7AORjQ0nQ2h+WEWFg
 Kmy7o8kxOpUmUo8HYR2RS51BV7I/FP8a4P+J7o3yogdxVkIgvaZGbjFDWQkk6r49Xx+c
 gz8rfgZb6EzMT50k0keR4ejVKlWy1OmYeHdWI9S3S4UM+RpAPddznQxIcmsAvijqcsgr
 wQlc+e5VXHi8NU9LY2qZ3b2ctn1vKi9wnR7Qom8REKS5L2GTkQ1B9PwG+EFsNpI/TEb9
 QuZQ==
X-Gm-Message-State: AB4q+uHhu5NzKffVuWtAnvfcUYcWz9eg8e42ebRHfqwzVr/1ftJicVxT
 GFYs69x3QyDO8nTydUGW3cnXYr/2yO9ezFtGDhczJ+FahkHexnBU67AAbEgv1bGrAcwcFsjB+Xs
 Hz1TH6txEiWE5iv9GE1iVCOm4jCnZg3nmNQ==
X-Gm-Gg: AZFdTZelPHCD33A6U7vz7QVhEs4cS2bYfmFmHaNU2FPaWWRVL43sb7/nsQxgYevDiNb
 2z1hlTMOFmBcAmE2l5IaiVhhgPUPXsv729YB0u6BUnHchZJrEtLl07R0dBytpviUQO/6HVRvyCX
 tFkA/FhyquGIv1NMUhrc+Kj+Ze1s6lXZ1x89ZKZyVOk5tOoxxOXnlR7ik251fXgt+hj6tK24xAn
 O5WTxv6q8SQsG8mmT5tZD+ERgnVz7lUATy0bg4ATJ1rNlpYsWJKB1WemrEc8rMTVw+itrAe7r3o
 AJjfm75brMwqI13ks2xxzc3mjDb0HfeR/sf7dTEOO9RwD8b3Mk3DUETDI4/2ese0l1ryb6YSQQJ
 nRgycCSGuTDXOzJFYIFx0kNU9iGlueFJc7HJWRGdtXprlk/1cds6FVDPetrH4xflezp03TNZmtE
 OkPbKy4hmIEMk=
X-Received: by 2002:a17:903:2c08:b0:2e9:8bd4:577d with SMTP id
 d9443c01a7336-2f49f5abf16mr56793115ad.37.1797262702319; Mon, 14 Dec 2026
 07:38:22 -0800 (PST)
Received: from 313336824172 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 07:38:21 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Girish Kumar <2girishkumar@gmail.com>
Date: Mon, 14 Dec 2026 07:38:21 -0800
X-Gm-Features: Aa3M54pS5hZ4YXYqlt6sNernwgrcua1qLcnW8qIlg85ogglUwBvDEIBnMRPeVrY
Message-ID: <CANxMjWTbntHgVkkDJOaaiebHyiMMtsONUZQOCiiQgd+nyyzwZg@mail.gmail.com>
Subject: [PATCH] kernel/freebsd/nic_uio: add write-combining for BAR mmap
To: dev@dpdk.org
Cc: bruce.richardson@intel.com
Content-Type: text/plain; charset="UTF-8"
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
diff --git a/doc/guides/freebsd_gsg/build_dpdk.rst
b/doc/guides/freebsd_gsg/build_dpdk.rst
index 9dafa64e..e6443978 100644
--- a/doc/guides/freebsd_gsg/build_dpdk.rst
+++ b/doc/guides/freebsd_gsg/build_dpdk.rst
@@ -163,6 +163,34 @@ running kernel prior to running any DPDK
application, e.g. using::

     kldload nic_uio

+Some devices (notably AWS ENA with Low Latency Queues) need
write-combining (WC)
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
+* ``hw.nic_uio.wc_activate`` defaults to ``0`` (master off; no WC).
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

-#. ENA PMD can operate with ``vfio-pci`` (*), ``igb_uio``, or
``uio_pci_generic`` driver.
+#. ENA PMD can operate with ``vfio-pci`` (*), ``igb_uio``, or
``uio_pci_generic``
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
    Insert ``igb_uio`` kernel module using the command ``modprobe uio;
insmod igb_uio.ko wc_activate=1``

+#. For FreeBSD ``nic_uio``:
+   Set ``kenv hw.nic_uio.wc_activate=1`` and
+   ``kenv hw.nic_uio.wc_bar_mask=0x4`` (ENA LLQ BAR 2), then
+   ``kldload nic_uio``. Both tunables are required. See the FreeBSD
+   Getting Started Guide.
+
 #. For ``vfio-pci``:
    Insert ``vfio-pci`` kernel module using the command ``modprobe vfio-pci``
    Please make sure that ``IOMMU`` is enabled in your system,
diff --git a/doc/guides/rel_notes/release_27_03.rst
b/doc/guides/rel_notes/release_27_03.rst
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
@@ -87,11 +101,92 @@ DRIVER_MODULE(nic_uio, pci, nic_uio_driver,
nic_uio_devclass, nic_uio_modevent,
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

@@ -106,19 +201,27 @@ nic_uio_mmap_single(struct cdev *cdev,
vm_ooffset_t *offset, vm_size_t size,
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

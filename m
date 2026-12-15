Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E453B606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 03:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jkYQkFq/
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C472A40116;
	Tue, 15 Dec 2026 04:28:24 +0100 (CET)
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com
 [209.85.222.169])
 by mails.dpdk.org (Postfix) with ESMTPS id 388CD401BB
 for <dev@dpdk.org>; Tue, 15 Dec 2026 04:28:22 +0100 (CET)
Received: by mail-qk1-f169.google.com with SMTP id
 af79cd13be357-93f20b304c0so22005285a.3
 for <dev@dpdk.org>; Mon, 14 Dec 2026 19:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797305301; x=1797910101; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0ZyE8efpxHnBLoFuCAf7EevCbFmj+jLtTq2Pe8/rj6E=;
 b=jkYQkFq/E4NChhWAtm6bxp9BysL7lxXxBrweIH1Vd8Z/V7qelynOtYiIisPEFDURm5
 sLs4LMVpVxdbSfVx1P5jCdlZcgj7uo45hq8d9rz8iSwAT6KFePwIlYTcK6RIEQ7btb/I
 wsYCHyUHZbHvOsSieULO/sQI0the6QY7KZsEtrFcOClPGQMCn7XTBese9jSi7PhycqU8
 hdO7wpnsTcRpf74U6KLhOXsA3zMPW2YR1+hPw+A2R5KsgoOrmnRIEr3jzqBgitGKASx0
 iaYAyCQvSTfG4SaTI2xi4Vf8QUImRIq7djg4ZHeaPhy4He6/NzPlIT5zYyGlwAEDMELo
 WYlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797305301; x=1797910101;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0ZyE8efpxHnBLoFuCAf7EevCbFmj+jLtTq2Pe8/rj6E=;
 b=YTkR9tmga5UIDsONftsQcuCZsgbcZEUTaZg8Ygg0VdUkcxAHDViebayD0hWwFFNoo+
 Fok6vfZoe0Y0fx/6BvNy6zI3aooXGfCJ16F0kC+bANRg/cjAXFFsh020weYRIohKhzDs
 8PdCDE6GEMZTt/0YlbaiV9jrRVEWJa/C1Bw5tjHNYrFZvtFDdXcIR/cd9Ny05RTcvUM0
 p+Q3MhPbHDIEVm+WmD/DGY1W6twe8XHenzEFGnzQBj69/UGR7duHGTn3fgnMwkDI+H6G
 CBX4bXG3Dcyjfk8gKIXUuTs088RPaxfeJh0bhY8VWSH8B78aBThmQ81naRDSOpclJjHc
 x0ug==
X-Gm-Message-State: APuU4Z893ujGe4ZyyscBWfjL4Q+wNLVCrCnLyDiX/0WCsLa9TQFaJy9C
 MZ1WCPIQYAFRC9fBFbZrEIfauGFBAGD+E0gkA+X/SCUMrS3QIbwBZR8n
X-Gm-Gg: AZFdTZfdEN6R1+FkJks1FbsERPzXij5gLgZ0OfIH5i/n0cr8qD4bSLFEj+Vl5AlBO/N
 I3Fy1Pkxz2Y7nJ/a/p8J79zIkIOok6sMJkiIn2zqpP/lVQdHNrQ3javvuGmCMvFQ9/m3cZSl6fl
 ZKJgcnXSBqkAsJMsgceRRUsgOKGSxTKIzHWySOfxsGhrFpNFXl/dwbPpPz7/iHr1BFE9XmRebWB
 fnhV1aqQRZFvn2KjPc3vOSGRaK/5JdAUqsKp2RwNWmsMa52wc0j6bitqsbPK+M8xTSIpDKADdiC
 +55YCXlLx9oi+JEOH3J2kLD4+IW6ZQmQAhG0EFu6zC4LGKZj5NWvdCKdWCHODNunEtcebj5NbkB
 Kw2Pa5ee1o/Pz3uHhE0fbF5tc5nrANQtImuEz8nGrQmu9jXQlthiEZ6LKnH2jb2WBIOn2u7m5ID
 RvbDW3YaKu9Cdj9/OKoCEzbhYSZPNXirRD8JbfMZJBoDUJTbGW4MMVGcTJy9rzd6OxnpMYpLy35
 EOaffmwctj3tcul9+1+JB0z82zctMoA2wMjffZFQxAKBbDnje54lO5jijI6ol76TO7jzFVetmFH
 49Y5H9HrtvXsM1DYmnGzAGcguSDVTVJqE9xdFTvT/7+HNqKMPIwyopXp+DQQNVFlgIaooDZ+j1d
 uoOLxTbnbjFUI9RS2dMpHfGEY+3KAeo8lhxuam2XkOQJvicVe0nNuA4RNH144
X-Received: by 2002:a05:620a:5412:20b0:93e:942f:b8b1 with SMTP id
 af79cd13be357-94caeac2a6emr111553985a.64.1797305301100; 
 Mon, 14 Dec 2026 19:28:21 -0800 (PST)
Received: from
 runnervm5g69j.1a0pt3bmd42enci0pqndhpjpvd.bx.internal.cloudapp.net
 ([172.178.107.7]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cb2ef9a9bsm18203385a.18.2026.12.14.19.28.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 19:28:20 -0800 (PST)
From: Girish Kumar <2girishkumar@gmail.com>
To: thomas@monjalon.net, bruce.richardson@intel.com, shaibran@amazon.com,
 evgenys@amazon.com, amitbern@amazon.com, atrwajee@amazon.com
Cc: dev@dpdk.org,
	stephen@networkplumber.org
Subject: [PATCH v3] kernel/freebsd/nic_uio: add write-combining for BAR mmap
Date: Tue, 15 Dec 2026 03:28:18 +0000
Message-ID: <20261215032818.2489-1-2girishkumar@gmail.com>
In-Reply-To: <20261214173947.2597-1-2girishkumar@gmail.com>
References: <20261214173947.2597-1-2girishkumar@gmail.com>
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

AWS ENA LLQ pushes descriptors and packet headers through a
prefetchable memory BAR and needs write-combining (WC) on that mapping
for good PCI push performance. FreeBSD ena(4) already maps the LLQ BAR
with VM_MEMATTR_WRITE_COMBINING, but nic_uio maps every BAR with
default attributes only, so the ENA PMD under nic_uio is slow.

Add hw.nic_uio.wc_activate and hw.nic_uio.wc_bar_mask to enable
VM_MEMATTR_WRITE_COMBINING on selected prefetchable memory BARs via
pmap_change_attr and *memattr in d_mmap, the same way ena(4) does.
WC requires activate != 0, the BAR bit set in the mask, and
PCIM_BAR_MEM_PREFETCH; I/O and non-prefetchable BARs are never
remapped. Both are loader tunables (kenv or loader.conf before
kldload), also exposed as read-only sysctls (CTLFLAG_RDTUN) so the
values in effect can be checked. For ENA LLQ both wc_activate=1 and
wc_bar_mask=0x4 are required.

The change is opt-in: both tunables default to 0 and mask 0 selects
no BARs, so virtio-pci and other devices bound to nic_uio keep their
current mappings unless their BAR is explicitly set in the mask.

Compat wrapper for pmap_change_attr void* vs vm_offset_t keyed at
__FreeBSD_version >= 1600016 (FreeBSD src dfb804eb57f1 /
68d2339bc6af).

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

Notes:
    v3:
    * commit log: drop the Linux igb_uio reference, point to FreeBSD
      ena(4) instead, and note that the change is opt-in so virtio-pci
      and other nic_uio devices are unaffected (Stephen Hemminger)
    * use bool for bar_wc[] and nic_uio_wc_wanted(), true/false, and
      explicit integer comparisons (CI AI review)
    * expose the tunables as CTLFLAG_RDTUN sysctls under a hw.nic_uio
      node instead of TUNABLE_INT, so they are visible with sysctl
      (CI AI review)
    * docs: mention sysctl hw.nic_uio; drop the amzn-drivers link added
      to ena.rst (checkpatch TYPO_SPELLING 'master'); release note no
      longer refers to igb_uio
    * style: drop redundant bar_wc init (softc is zeroed), stray blank line
    v2: resend via git send-email (v1 was line-wrapped and did not apply);
        doc wording fix.

 .mailmap                               |   1 +
 doc/guides/freebsd_gsg/build_dpdk.rst  |  29 ++++++
 doc/guides/nics/ena.rst                |  35 +++++--
 doc/guides/rel_notes/release_27_03.rst |  11 +++
 kernel/freebsd/nic_uio/nic_uio.c       | 122 +++++++++++++++++++++++--
 5 files changed, 185 insertions(+), 13 deletions(-)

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
index 9dafa64e..fef519ac 100644
--- a/doc/guides/freebsd_gsg/build_dpdk.rst
+++ b/doc/guides/freebsd_gsg/build_dpdk.rst
@@ -163,6 +163,35 @@ running kernel prior to running any DPDK application, e.g. using::
 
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
+``nic_uio_load``. Both are read-only at runtime; once the module is loaded,
+``sysctl hw.nic_uio`` shows the values in effect. Supported on ``i386`` /
+``amd64`` / ``aarch64`` only (same arch gate as FreeBSD ``ena(4)``).
+
 .. note::
 
     If the ports to be used are currently bound to a existing kernel driver
diff --git a/doc/guides/nics/ena.rst b/doc/guides/nics/ena.rst
index d829e885..bc4d9f27 100644
--- a/doc/guides/nics/ena.rst
+++ b/doc/guides/nics/ena.rst
@@ -175,18 +175,22 @@ ENA Configuration Parameters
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
+tunables described under Prerequisites below (see also the FreeBSD GSG).
 
 Prerequisites
 -------------
@@ -194,14 +198,25 @@ Prerequisites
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
@@ -209,6 +224,12 @@ Prerequisites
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
index a91813fa..b294f20b 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,17 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **FreeBSD nic_uio: add optional write-combining for PCI BAR mmap (ENA LLQ).**
+
+  Added ``hw.nic_uio.wc_activate`` and ``hw.nic_uio.wc_bar_mask`` tunables so
+  selected **prefetchable** memory BARs can be mapped with
+  ``VM_MEMATTR_WRITE_COMBINING``, matching FreeBSD ``ena(4)``.
+  Defaults are fail-closed (both default to ``0``; mask ``0`` selects no
+  BARs). WC requires activate, a mask bit, and a prefetchable memory BAR;
+  I/O and non-prefetchable BARs are never remapped. The tunables are also
+  exposed as read-only ``hw.nic_uio`` sysctls. For ENA LLQ both
+  ``wc_activate=1`` and ``wc_bar_mask=0x4`` are required.
+
 
 Removed Items
 -------------
diff --git a/kernel/freebsd/nic_uio/nic_uio.c b/kernel/freebsd/nic_uio/nic_uio.c
index 00438928..6d9076e1 100644
--- a/kernel/freebsd/nic_uio/nic_uio.c
+++ b/kernel/freebsd/nic_uio/nic_uio.c
@@ -14,11 +14,13 @@ __FBSDID("$FreeBSD$");
 #include <sys/lock.h>
 #include <sys/rwlock.h>
 #include <sys/proc.h>
+#include <sys/sysctl.h>
 
 #include <machine/bus.h>
 #include <dev/pci/pcivar.h> /* For pci_get macros! */
 #include <dev/pci/pcireg.h> /* The softc holds our per-instance data. */
 #include <vm/vm.h>
+#include <vm/pmap.h>
 #include <vm/uma.h>
 #include <vm/vm_object.h>
 #include <vm/vm_page.h>
@@ -31,6 +33,25 @@ __FBSDID("$FreeBSD$");
 static device_t detached_devices[MAX_DETACHED_DEVICES] = {};
 static int num_detached = 0;
 
+/*
+ * Write-combining (WC) for PCI memory BARs (ENA LLQ, etc.).
+ * Fail-closed: both tunables default to 0. WC only when
+ * wc_activate != 0, the corresponding wc_bar_mask bit is set, and the
+ * BAR is prefetchable memory (PCIM_BAR_MEM_PREFETCH). Mask 0 selects
+ * no BARs. ENA LLQ requires wc_activate=1 and wc_bar_mask=0x4 (BAR2).
+ * Both are loader tunables, readable at runtime with sysctl.
+ */
+static SYSCTL_NODE(_hw, OID_AUTO, nic_uio, CTLFLAG_RD | CTLFLAG_MPSAFE, 0,
+	    "nic_uio driver parameters");
+
+static int nic_uio_wc_activate;
+SYSCTL_INT(_hw_nic_uio, OID_AUTO, wc_activate, CTLFLAG_RDTUN,
+	    &nic_uio_wc_activate, 0, "Enable write-combining on selected BARs");
+
+static int nic_uio_wc_bar_mask;
+SYSCTL_INT(_hw_nic_uio, OID_AUTO, wc_bar_mask, CTLFLAG_RDTUN,
+	    &nic_uio_wc_bar_mask, 0, "Bit mask of BARs eligible for write-combining");
+
 struct nic_uio_softc {
 	device_t        dev_t;
 	struct cdev     *my_cdev;
@@ -38,6 +59,7 @@ struct nic_uio_softc {
 	struct resource *bar_res[MAX_BARS];
 	u_long           bar_start[MAX_BARS];
 	u_long           bar_size[MAX_BARS];
+	bool             bar_wc[MAX_BARS];
 };
 
 /* Function prototypes */
@@ -87,11 +109,91 @@ DRIVER_MODULE(nic_uio, pci, nic_uio_driver, nic_uio_devclass, nic_uio_modevent,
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
+/* True if WC should be attempted for this BAR (config dword given). */
+static bool
+nic_uio_wc_wanted(unsigned int bar, uint32_t bar_val)
+{
+	if (nic_uio_wc_activate == 0)
+		return false;
+	if ((nic_uio_wc_bar_mask & (1U << bar)) == 0)
+		return false;
+	if (PCI_BAR_IO(bar_val) != 0)
+		return false;
+	if ((bar_val & PCIM_BAR_MEM_PREFETCH) == 0)
+		return false;
+	return true;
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
+		sc->bar_wc[bar] = true;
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
 
@@ -106,19 +208,27 @@ nic_uio_mmap_single(struct cdev *cdev, vm_ooffset_t *offset, vm_size_t size,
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
-- 
2.47.3


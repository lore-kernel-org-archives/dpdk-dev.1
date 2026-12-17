Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD3B606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 08:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V4yMWWJH
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0D79A4041A;
	Thu, 17 Dec 2026 09:16:34 +0100 (CET)
Received: from mail-dy1-x1330.google.com (mail-dy1-x1330.google.com
 [IPv6:2607:f8b0:4864:20::1330])
 by mails.dpdk.org (Postfix) with ESMTPS id 3C339402F9
 for <dev@dpdk.org>; Thu, 17 Dec 2026 09:16:33 +0100 (CET)
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-38a4e434818so825712eec.0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 00:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797495392; x=1798100192; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/TZc8xBBcHX9wg6hI+8J4G8fKY9weFNIPL71BtNoJ2E=;
 b=V4yMWWJHEt+F4IlB3P38a98hehZDhib0MbwbZhynnhrZTb6NE9yaoeTMMMaYgRXNXs
 kvyNwaKrhBknEb0KuLq/Ym1YAA/uIKuOJKtEknioYQTY+ZHivjnihwrujK9mPWJyHMMs
 5+lYL19EU8NrYOFteZpNfN9VkJOvtwHMsgBRfyzNAL9FQ10NemrTjR6j1wB9tE3FrrNR
 MzhYDMyQES7SOcifUBlmS9O8F3pAyZP43J+xhUQvPX1/I5jX1YqGUzuJ/lPH5MNJcuNE
 P7n0fIxNGWrQBV/672jQjWFRjaW4JkPoy8AnOfAn3Wrz2sxiSpmTtEjghyKtJSxFlxBL
 SQ2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797495392; x=1798100192;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/TZc8xBBcHX9wg6hI+8J4G8fKY9weFNIPL71BtNoJ2E=;
 b=rigJErZiGfUVfTnVQ3EIHcJ6VyUV2xCTSSbngt31mYt0SYso+BBIdcTmn4ZSZ8cg4a
 SwIG7ltDUN28euvfEph7ihyU5h5qFCAE9wYhba1AeYdAsxuEDZdJwPUatNkGcclgtP4G
 dvWuqq/jdYntOHbktw/XklZBnQa7hqu4AcoR4MEek5j9XLAW9NrOifryQoRwqsFJEhfR
 hiDm1fOD01ipRkz0UegbjUAG3/yQg07L6E/CzdPK34kTi/OLl3ij/NBfuyvHmc8qL7N+
 Fcwuz+4LC/3+o7TStBDwp0Ncq5M9xferznAgsZi4IAvJUzSLteswanPyJXzjpV0dtDVm
 VyWQ==
X-Gm-Message-State: AB4q+uEBCHyXEI+cPaxsVMdZG0e9UWgiAPgspxcMkjtIj0HMxViazTCL
 gDrWoGR/8iKk2SDoTlBVluw+NLvXgHSPa266P1fcpBzGnN7+3R3uFCJ1
X-Gm-Gg: AZFdTZcW5Uo8ccbyoFlB+tWth3VPgTfOOUZcq1RbfDmMJXHsSTBG77x5PB/NFbl8Ukp
 QW189jW2xgB8JrjsSpA15NQX1JtqABZ3GzcXnHIriokCGRBbpFLjYy7MLjXO9I96XFu7+0LI8bq
 RZVVr0f9H6vs2fgsAZnKibYmUTVAHbhPmEw8PMPwKqjHX6TOFdAoO2IECC31dCc1AOZTWvEnLkW
 1XbtVrvLYwjugQ04HVywZXEp2NxqK50HtO7Eqlmk9rSTkhiccZ+/F84sz4m7031qpMuv9ncCY2a
 TVbeqmPWXHsfQGcoLkXakwUnZpi5Pu7Ff+L1DkrlfH05Oxj87lu2WyFWZJzl2vOBYlRwOoUu8O4
 cY4tOD0v/mzw9Qb6G2ZTlxz4SajO2sRsad8MxNmWBUiyIx3ZibE/Q4n9vKvAjq/L7erTsw8wggX
 +cEfXD6epvhwtD9FP4h0kYwmc58Wpff6qe5JLk6f5kxKwftLii1sTj29yCa+dwlY2G+ctjnNsJ2
 LV8NtNPX7Ior9qovQPXuaRjxulocWLIjyap1Z8we8LL2ca+tPDNoxM9IxpRRkMICsdPrHUA2l0A
 XgWiw3OlJFcujoigeUZw1dMFPi+bHmmpTYXRtNsUQHjc2yy55GyFv7Smn4iEDXBm30RUeNGEOU7
 l9yHtIkn+vc0YONl/DAwIFZF1kjhQAB4Auo60hxpCJJRq4pJfkSNfJekTWR9wmVfPxgkHLobLQX
 re13/gocM=
X-Received: by 2002:a05:7301:9f18:b0:389:9ebd:5538 with SMTP id
 5a478bee46e88-38a71e7aaddmr1767225eec.0.1797495391315; 
 Thu, 17 Dec 2026 00:16:31 -0800 (PST)
Received: from
 runnervm5g69j.x4bj4itynosevhbe4vv11xkrfg.phxx.internal.cloudapp.net
 ([20.172.37.238]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a3cf81sm17546629eec.20.2026.12.17.00.16.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 00:16:30 -0800 (PST)
From: Girish Kumar <2girishkumar@gmail.com>
To: thomas@monjalon.net, bruce.richardson@intel.com, chenbox@nvidia.com,
 nipun.gupta@amd.com, shaibran@amazon.com, evgenys@amazon.com,
 amitbern@amazon.com, atrwajee@amazon.com
Cc: dev@dpdk.org,
	stephen@networkplumber.org
Subject: [PATCH v4 1/2] kernel/freebsd/nic_uio: add write-combining for BAR
 mmap
Date: Thu, 17 Dec 2026 08:16:28 +0000
Message-ID: <20261217081629.2442-2-2girishkumar@gmail.com>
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AWS ENA Low Latency Queues (LLQ) push Tx descriptors and packet
headers through a prefetchable memory BAR, which must be mapped
write-combining (WC) for good performance. FreeBSD ena(4) maps that
BAR with VM_MEMATTR_WRITE_COMBINING, but nic_uio maps every BAR
uncached.

WC is not safe for every device: posted writes may be merged or
reordered, and nic_uio cannot tell from the PCI registers whether a
BAR holds push buffers or doorbells. Only the driver knows, which is
why Linux leaves the decision to the PMD with RTE_PCI_DRV_WC_ACTIVATE.

Let userspace ask for a WC mapping by setting a flag bit in the mmap
offset, with helpers in a new nic_uio.h header shared with the FreeBSD
PCI bus driver. The plain offset, BAR index times PAGE_SIZE, keeps its
meaning, so existing userspace is unaffected.

A WC request is granted only for a prefetchable memory BAR, and the
kernel mapping of the BAR is switched to WC as well, as ena(4) does,
so that both mappings agree. Otherwise, or when the
hw.nic_uio.wc_enable loader tunable is 0, mmap fails with EINVAL and
the caller can fall back to an uncached mapping. Older nic_uio already
fails such offsets with EINVAL.

WC is supported on the same architectures as in ena(4): amd64, i386
and aarch64.

Signed-off-by: Girish Kumar <2girishkumar@gmail.com>
---
 .mailmap                              |   1 +
 doc/guides/freebsd_gsg/build_dpdk.rst |   6 ++
 kernel/freebsd/nic_uio/nic_uio.c      | 136 ++++++++++++++++++++++++--
 kernel/freebsd/nic_uio/nic_uio.h      |  40 ++++++++
 4 files changed, 173 insertions(+), 10 deletions(-)
 create mode 100644 kernel/freebsd/nic_uio/nic_uio.h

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
index 9dafa64e..ab89732f 100644
--- a/doc/guides/freebsd_gsg/build_dpdk.rst
+++ b/doc/guides/freebsd_gsg/build_dpdk.rst
@@ -182,6 +182,12 @@ To load the module during boot place the following into ``/boot/loader.conf``:
 
     ``nic_uio_load="YES"`` must appear after the contigmem_load directive, if it exists.
 
+On amd64, i386 and aarch64, ``nic_uio`` maps a prefetchable memory BAR
+with write-combining when DPDK asks for it, i.e. for drivers which need it,
+such as ENA with Low Latency Queues. No configuration is required.
+This can be disabled by setting the ``hw.nic_uio.wc_enable`` loader tunable
+to ``0`` before loading the module, in which case uncached mappings are used.
+
 By default, the ``nic_uio`` module will take ownership of network ports if they are
 recognized DPDK devices and are not owned by another module. However, since
 the FreeBSD kernel includes support, either built-in, or via a separate driver
diff --git a/kernel/freebsd/nic_uio/nic_uio.c b/kernel/freebsd/nic_uio/nic_uio.c
index 00438928..ee5d9688 100644
--- a/kernel/freebsd/nic_uio/nic_uio.c
+++ b/kernel/freebsd/nic_uio/nic_uio.c
@@ -14,16 +14,19 @@ __FBSDID("$FreeBSD$");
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
 #include <vm/vm_pager.h>
 
+#include "nic_uio.h"
 
 #define MAX_BARS (PCIR_MAX_BAR_0 + 1)
 
@@ -31,6 +34,23 @@ __FBSDID("$FreeBSD$");
 static device_t detached_devices[MAX_DETACHED_DEVICES] = {};
 static int num_detached = 0;
 
+/* Same architectures as the write-combining support in FreeBSD ena(4). */
+#if defined(__i386__) || defined(__amd64__) || defined(__aarch64__)
+#define NIC_UIO_HAVE_WC 1
+#endif
+
+static SYSCTL_NODE(_hw, OID_AUTO, nic_uio, CTLFLAG_RD | CTLFLAG_MPSAFE, 0,
+	    "nic_uio driver parameters");
+
+/*
+ * Kill switch for write-combining BAR mappings requested by userspace
+ * with NIC_UIO_MAP_WC_FLAG. When 0, such requests fail with EINVAL and
+ * DPDK falls back to an uncached mapping.
+ */
+static int nic_uio_wc_enable = 1;
+SYSCTL_INT(_hw_nic_uio, OID_AUTO, wc_enable, CTLFLAG_RDTUN,
+	    &nic_uio_wc_enable, 0, "Allow write-combining BAR mappings");
+
 struct nic_uio_softc {
 	device_t        dev_t;
 	struct cdev     *my_cdev;
@@ -38,6 +58,7 @@ struct nic_uio_softc {
 	struct resource *bar_res[MAX_BARS];
 	u_long           bar_start[MAX_BARS];
 	u_long           bar_size[MAX_BARS];
+	bool             bar_wc[MAX_BARS];
 };
 
 /* Function prototypes */
@@ -87,11 +108,89 @@ DRIVER_MODULE(nic_uio, pci, nic_uio_driver, nic_uio_devclass, nic_uio_modevent,
 DRIVER_MODULE(nic_uio, pci, nic_uio_driver, nic_uio_modevent, 0);
 #endif
 
+#ifdef NIC_UIO_HAVE_WC
+/* FreeBSD 16 (1600016) changed the first argument to void *. */
+static int
+nic_uio_pmap_change_attr(void *va, vm_size_t len, int mode)
+{
+#if __FreeBSD_version >= 1600016
+	return pmap_change_attr(va, len, mode);
+#else
+	return pmap_change_attr((vm_offset_t)va, len, mode);
+#endif
+}
+
+/*
+ * Once a BAR is switched to write-combining, all its pages are mapped
+ * that way, including by later mappings that did not ask for it, so
+ * user and kernel mappings of the BAR never disagree.
+ */
+static bool
+nic_uio_paddr_is_wc(struct nic_uio_softc *sc, vm_ooffset_t paddr)
+{
+	unsigned int i;
+
+	for (i = 0; i < MAX_BARS; i++) {
+		if (!sc->bar_wc[i])
+			continue;
+		if (paddr >= (vm_ooffset_t)sc->bar_start[i] &&
+		    paddr < (vm_ooffset_t)(sc->bar_start[i] +
+				sc->bar_size[i]))
+			return true;
+	}
+	return false;
+}
+#endif
+
+/*
+ * Switch a BAR to write-combining on request of userspace. Only
+ * prefetchable memory BARs are eligible. The kernel mapping of the BAR
+ * is changed too, as ena(4) does, so that user and kernel mappings of
+ * the BAR agree.
+ */
+static int
+nic_uio_set_wc(struct nic_uio_softc *sc, unsigned int bar, uint32_t bar_val)
+{
+	int error = EINVAL;
+#ifdef NIC_UIO_HAVE_WC
+	struct resource *res = sc->bar_res[bar];
+	void *va;
+
+	if (sc->bar_wc[bar])
+		return 0;
+	if (nic_uio_wc_enable == 0 || PCI_BAR_IO(bar_val) != 0 ||
+	    (bar_val & PCIM_BAR_MEM_PREFETCH) == 0)
+		return error;
+
+	error = 0;
+	va = rman_get_virtual(res);
+	if (va != NULL)
+		error = nic_uio_pmap_change_attr(va, rman_get_size(res),
+				VM_MEMATTR_WRITE_COMBINING);
+	if (error != 0) {
+		device_printf(sc->dev_t,
+			"Bar %u: cannot enable write-combining: %d\n",
+			bar, error);
+		return error;
+	}
+	sc->bar_wc[bar] = true;
+#else
+	(void)sc;
+	(void)bar;
+	(void)bar_val;
+#endif
+	return error;
+}
+
 static int
 nic_uio_mmap(struct cdev *cdev, vm_ooffset_t offset, vm_paddr_t *paddr,
 		int prot, vm_memattr_t *memattr)
 {
 	*paddr = offset;
+#ifdef NIC_UIO_HAVE_WC
+	if (nic_uio_paddr_is_wc(cdev->si_drv1, offset))
+		*memattr = VM_MEMATTR_WRITE_COMBINING;
+#endif
 	return 0;
 }
 
@@ -102,23 +201,33 @@ nic_uio_mmap_single(struct cdev *cdev, vm_ooffset_t *offset, vm_size_t size,
 	/*
 	 * The BAR index is encoded in the offset.  Divide the offset by
 	 *  PAGE_SIZE to get the index of the bar requested by the user
-	 *  app.
+	 *  app. NIC_UIO_MAP_WC_FLAG asks for a write-combining mapping,
+	 *  see nic_uio.h.
 	 */
-	unsigned bar = *offset/PAGE_SIZE;
+	bool wc = NIC_UIO_MAP_IS_WC(*offset);
+	uint64_t idx = NIC_UIO_MAP_BAR(*offset);
 	struct nic_uio_softc *sc = cdev->si_drv1;
+	unsigned int bar;
+	uint32_t bar_val;
+	int error;
 
-	if (bar >= MAX_BARS)
+	if (idx >= MAX_BARS)
 		return EINVAL;
+	bar = idx;
+
+	bar_val = pci_read_config(sc->dev_t, PCIR_BAR(bar), 4);
 
 	if (sc->bar_res[bar] == NULL) {
 		sc->bar_id[bar] = PCIR_BAR(bar);
 
-		if (PCI_BAR_IO(pci_read_config(sc->dev_t, sc->bar_id[bar], 4)))
-			sc->bar_res[bar] = bus_alloc_resource_any(sc->dev_t, SYS_RES_IOPORT,
-					&sc->bar_id[bar], RF_ACTIVE);
+		if (PCI_BAR_IO(bar_val))
+			sc->bar_res[bar] = bus_alloc_resource_any(sc->dev_t,
+					SYS_RES_IOPORT, &sc->bar_id[bar],
+					RF_ACTIVE);
 		else
-			sc->bar_res[bar] = bus_alloc_resource_any(sc->dev_t, SYS_RES_MEMORY,
-					&sc->bar_id[bar], RF_ACTIVE);
+			sc->bar_res[bar] = bus_alloc_resource_any(sc->dev_t,
+					SYS_RES_MEMORY, &sc->bar_id[bar],
+					RF_ACTIVE);
 	}
 	if (sc->bar_res[bar] == NULL)
 		return ENXIO;
@@ -126,8 +235,15 @@ nic_uio_mmap_single(struct cdev *cdev, vm_ooffset_t *offset, vm_size_t size,
 	sc->bar_start[bar] = rman_get_start(sc->bar_res[bar]);
 	sc->bar_size[bar] = rman_get_size(sc->bar_res[bar]);
 
-	device_printf(sc->dev_t, "Bar %u @ %lx, size %lx\n", bar,
-			sc->bar_start[bar], sc->bar_size[bar]);
+	if (wc) {
+		error = nic_uio_set_wc(sc, bar, bar_val);
+		if (error != 0)
+			return error;
+	}
+
+	device_printf(sc->dev_t, "Bar %u @ %lx, size %lx%s\n", bar,
+			sc->bar_start[bar], sc->bar_size[bar],
+			sc->bar_wc[bar] ? " (write-combining)" : "");
 
 	*offset = sc->bar_start[bar];
 	*obj = vm_pager_allocate(OBJT_DEVICE, cdev, size, nprot, *offset,
diff --git a/kernel/freebsd/nic_uio/nic_uio.h b/kernel/freebsd/nic_uio/nic_uio.h
new file mode 100644
index 00000000..522fdb16
--- /dev/null
+++ b/kernel/freebsd/nic_uio/nic_uio.h
@@ -0,0 +1,40 @@
+/* SPDX-License-Identifier: BSD-3-Clause
+ * Copyright(c) 2026 Girish Kumar <2girishkumar@gmail.com>
+ */
+
+#ifndef _NIC_UIO_H_
+#define _NIC_UIO_H_
+
+/*
+ * mmap(2) offset encoding for /dev/nic_uio devices.
+ *
+ * This header is shared by the nic_uio kernel module and the FreeBSD
+ * PCI bus driver (drivers/bus/pci/bsd), and only uses definitions
+ * available both in the kernel and in userspace.
+ *
+ * The BAR index is the mmap offset divided by PAGE_SIZE. Setting
+ * NIC_UIO_MAP_WC_FLAG in the offset asks for a write-combining (WC)
+ * mapping of that BAR. nic_uio grants it only for a prefetchable memory
+ * BAR and fails the mmap with EINVAL otherwise. nic_uio versions that
+ * predate this flag also fail such offsets with EINVAL, so the caller
+ * must then retry with the plain NIC_UIO_MAP_OFFSET().
+ */
+
+#include <sys/param.h>	/* PAGE_SIZE */
+
+#define NIC_UIO_MAP_WC_SHIFT	40
+#define NIC_UIO_MAP_WC_FLAG	((uint64_t)1 << NIC_UIO_MAP_WC_SHIFT)
+
+/* Offset of an uncached mapping of a BAR, unchanged from older nic_uio. */
+#define NIC_UIO_MAP_OFFSET(bar)	((uint64_t)(bar) * PAGE_SIZE)
+
+/* Offset of a write-combining mapping of a BAR. */
+#define NIC_UIO_MAP_WC(bar)	(NIC_UIO_MAP_OFFSET(bar) | NIC_UIO_MAP_WC_FLAG)
+
+/* Decode an mmap offset. */
+#define NIC_UIO_MAP_IS_WC(off) \
+	(((uint64_t)(off) & NIC_UIO_MAP_WC_FLAG) != 0)
+#define NIC_UIO_MAP_BAR(off) \
+	(((uint64_t)(off) & ~NIC_UIO_MAP_WC_FLAG) / PAGE_SIZE)
+
+#endif /* _NIC_UIO_H_ */
-- 
2.47.3


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C44606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 13:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IIVegPTd
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0E712401BD;
	Tue, 15 Dec 2026 14:17:40 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by mails.dpdk.org (Postfix) with ESMTPS id BC68140150
 for <dev@dpdk.org>; Tue, 15 Dec 2026 14:17:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797340657;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=MNmY2W/O8TGvPzn7HaA2jl5GXABdkrChOgHR5dV+zcY=;
 b=IIVegPTdZYEY6/Rk32MopaEBJkqsGGwIgmkFWCkR3FSmZDAycfEiA1jsxvgtrUFAQLQ+p6
 ulIAMyOvjRR2rXJbRPT9UbKluyNosXr3n3ouVz3p+OPZZ3IuKbn8epBtFPPK00+z87Kk2/
 96xoO08i6USatl+PGJ0sZOBzSFDxTWY=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-209-riLtv9gaMkalMV9p1lztJw-1; Tue,
 15 Dec 2026 13:17:33 +0000
X-MC-Unique: riLtv9gaMkalMV9p1lztJw-1
X-Mimecast-MFC-AGG-ID: riLtv9gaMkalMV9p1lztJw_1797340652
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2BBBB19560AA; Tue, 15 Dec 2026 13:17:32 +0000 (UTC)
Received: from ringo.home (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id BD29F18004FE; Tue, 15 Dec 2026 13:17:29 +0000 (UTC)
From: Robin Jarry <rjarry@redhat.com>
To: dev@dpdk.org, Bruce Richardson <bruce.richardson@intel.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>,
 Jerin Jacob <jerinj@marvell.com>
Cc: David Marchand <david.marchand@redhat.com>,
	stable@dpdk.org
Subject: [RFC PATCH dpdk] eal/x86: force plain mov for I/O memory access
Date: Tue, 15 Dec 2026 14:17:20 +0100
Message-ID: <20261215131720.1103026-1-rjarry@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: GTD6V5OeIu5NMI7i5EHhb8a7LdkoN3Hnal4rPODpzpY_1797340652
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An application built with clang 22 and -march=x86-64-v3 crashes with
SIGILL when probing an igb device emulated by QEMU/KVM:

  Program terminated with signal SIGILL, Illegal instruction.
  e1000_release_swfw_sync_82575 (mask=2) at e1000_82575.c:1041
  1041            swfw_sync &= (u32)~mask;
  igb_reset_swfw_lock () at igb_ethdev.c:668
  eth_igb_dev_init () at igb_ethdev.c:828

The compiler merges the register read with the operation that follows
it into a single BMI1 instruction:

  andn   0x5b5c(%rax),%ecx,%eax

The CPU supports this instruction and it works on regular memory.
However, the registers of an emulated device are not backed by memory.
Accessing them exits to KVM, which must decode and emulate the
instruction. The KVM emulator only supports a subset of the x86
instruction set [1]. It knows nothing about andn and, depending on the
kernel version, supports either no VEX encoded instruction at all or
only a few moves. When it fails to decode an instruction, KVM injects
an invalid opcode exception, which the guest kernel reports as SIGILL
with si_code ILL_ILLOPN. Devices whose registers are directly mapped in
the guest do not have this problem.

The compiler is not at fault. A volatile access guarantees that the
access occurs once and with the proper size, not which instruction
performs it.

This is not specific to clang nor to this function. Bug 1691 reports
a SIGILL with the same si_code when running VPP in a QEMU VM with e1000
interfaces. The same crash affects testpmd on Ubuntu 24.04 with GCC 13
and -O3, but not with GCC 11 [2]. It occurs when reading E1000_LEDCTL
(0xe00) in e1000_id_led_init_generic(). A QEMU issue [3] describes
a SIGILL in the same function, on the same register, and identifies the
instruction:

  vmovd  0xe00(%rax),%xmm0

There, the compiler loads the register directly in a vector register
because it merges the stores that follow. Commit 4d0b1e252a58
("net/e1000/base: fix crash on init with GCC 13") adds a barrier between
these stores, which avoids the problem for that function only.

Adding more compiler barriers is not a proper solution. A barrier orders
memory accesses, it does not control which instructions perform them.
rte_read32() already ends with one and the crash above still occurs: the
bitwise operation on the loaded value is not a memory access, so the
compiler remains free to merge it with the load. Adding a second barrier
after the read generates the same andn. The barrier in
e1000_id_led_init_generic() only works because it happens to separate
stores that the compiler would otherwise merge. Relying on this requires
inspecting the code generated for every register access, in every
driver, again for each new compiler version and set of flags.

Fixing KVM is not enough either. Supporting andn in its emulator would
be an improvement but it would not address vmovd, nor the many other
BMI, AVX and AVX512 instructions that accept a memory operand and that
a compiler may select. Such a fix would also need to be deployed on the
hosts, which DPDK users often do not control, and it would not cover
other hypervisors that have similar limitations. Software that accesses
device registers must choose the instruction that does it.

Use inline assembly to force a plain mov in the relaxed accessors, on
which all the others are based. Linux does the same for readl() and
writel() [4] and DPDK already does it on arm64. This protects all
drivers that use these accessors, whatever the compiler, at the cost of
an occasional extra mov.

Introduce RTE_NATIVE_IO_RELAXED to allow an architecture to only
override the relaxed accessors without having to duplicate the others.
Preserve the generic implementation for MSVC, which does not support
inline assembly, and for 64-bit accesses on 32-bit x86, which has no
64-bit general purpose registers.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/arch/x86/kvm/emulate.c
[2] https://inbox.dpdk.org/dev/aOkIFu1EtAcgId22@bricha3-mobl1.ger.corp.intel.com
[3] https://gitlab.com/qemu-project/qemu/-/issues/2784
[4] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/arch/x86/include/asm/io.h

Bugzilla ID: 1691
Fixes: 4540fbb2ae41 ("eal: add generic I/O device read/write implementation")
Cc: stable@dpdk.org

Signed-off-by: Robin Jarry <rjarry@redhat.com>
---
 lib/eal/include/generic/rte_io.h |   2 +
 lib/eal/x86/include/rte_io.h     | 118 +++++++++++++++++++++++++++++++
 2 files changed, 120 insertions(+)

diff --git a/lib/eal/include/generic/rte_io.h b/lib/eal/include/generic/rte_io.h
index 73b0f7a9f4d4..6d24aa0524df 100644
--- a/lib/eal/include/generic/rte_io.h
+++ b/lib/eal/include/generic/rte_io.h
@@ -272,6 +272,7 @@ rte_write32_wc_relaxed(uint32_t value, volatile void *addr);
 
 #ifndef RTE_OVERRIDE_IO_H
 
+#ifndef RTE_NATIVE_IO_RELAXED
 static __rte_always_inline uint8_t
 rte_read8_relaxed(const volatile void *addr)
 {
@@ -319,6 +320,7 @@ rte_write64_relaxed(uint64_t value, volatile void *addr)
 {
 	*(volatile uint64_t *)addr = value;
 }
+#endif /* RTE_NATIVE_IO_RELAXED */
 
 static __rte_always_inline uint8_t
 rte_read8(const volatile void *addr)
diff --git a/lib/eal/x86/include/rte_io.h b/lib/eal/x86/include/rte_io.h
index 7087e728ce00..04a8b585ee9e 100644
--- a/lib/eal/x86/include/rte_io.h
+++ b/lib/eal/x86/include/rte_io.h
@@ -5,9 +5,127 @@
 #ifndef _RTE_IO_X86_H_
 #define _RTE_IO_X86_H_
 
+#include <stdint.h>
+#include <rte_common.h>
 #include <rte_compat.h>
 #include "rte_cpuflags.h"
 
+/*
+ * Device registers may be emulated by a hypervisor which has to decode the
+ * instruction that accesses them. Only a subset of the instruction set is
+ * supported for that purpose (e.g. KVM injects #UD on andn and most of AVX).
+ *
+ * A volatile access does not prevent the compiler from merging it with another
+ * operation into such an instruction. Force a plain mov instead.
+ *
+ * MSVC does not support inline assembly, use the generic implementation.
+ */
+#ifndef RTE_TOOLCHAIN_MSVC
+#define RTE_NATIVE_IO_RELAXED
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+static __rte_always_inline uint8_t
+rte_read8_relaxed(const volatile void *addr)
+{
+	uint8_t val;
+
+	asm volatile("movb %1, %0"
+		: "=q" (val)
+		: "m" (*(const volatile uint8_t *)addr));
+	return val;
+}
+
+static __rte_always_inline uint16_t
+rte_read16_relaxed(const volatile void *addr)
+{
+	uint16_t val;
+
+	asm volatile("movw %1, %0"
+		: "=r" (val)
+		: "m" (*(const volatile uint16_t *)addr));
+	return val;
+}
+
+static __rte_always_inline uint32_t
+rte_read32_relaxed(const volatile void *addr)
+{
+	uint32_t val;
+
+	asm volatile("movl %1, %0"
+		: "=r" (val)
+		: "m" (*(const volatile uint32_t *)addr));
+	return val;
+}
+
+#ifdef RTE_ARCH_X86_64
+static __rte_always_inline uint64_t
+rte_read64_relaxed(const volatile void *addr)
+{
+	uint64_t val;
+
+	asm volatile("movq %1, %0"
+		: "=r" (val)
+		: "m" (*(const volatile uint64_t *)addr));
+	return val;
+}
+#else
+/* No 64-bit general purpose registers. */
+static __rte_always_inline uint64_t
+rte_read64_relaxed(const volatile void *addr)
+{
+	return *(const volatile uint64_t *)addr;
+}
+#endif
+
+static __rte_always_inline void
+rte_write8_relaxed(uint8_t value, volatile void *addr)
+{
+	asm volatile("movb %1, %0"
+		: "=m" (*(volatile uint8_t *)addr)
+		: "q" (value));
+}
+
+static __rte_always_inline void
+rte_write16_relaxed(uint16_t value, volatile void *addr)
+{
+	asm volatile("movw %1, %0"
+		: "=m" (*(volatile uint16_t *)addr)
+		: "r" (value));
+}
+
+static __rte_always_inline void
+rte_write32_relaxed(uint32_t value, volatile void *addr)
+{
+	asm volatile("movl %1, %0"
+		: "=m" (*(volatile uint32_t *)addr)
+		: "r" (value));
+}
+
+#ifdef RTE_ARCH_X86_64
+static __rte_always_inline void
+rte_write64_relaxed(uint64_t value, volatile void *addr)
+{
+	asm volatile("movq %1, %0"
+		: "=m" (*(volatile uint64_t *)addr)
+		: "r" (value));
+}
+#else
+static __rte_always_inline void
+rte_write64_relaxed(uint64_t value, volatile void *addr)
+{
+	*(volatile uint64_t *)addr = value;
+}
+#endif
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* RTE_TOOLCHAIN_MSVC */
+
 #define RTE_NATIVE_WRITE32_WC
 #include "generic/rte_io.h"
 
-- 
2.56.1


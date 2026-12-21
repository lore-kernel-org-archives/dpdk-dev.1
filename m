Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB99606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:08:31 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0CA67401F3;
	Mon, 21 Dec 2026 13:07:07 +0100 (CET)
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
 by mails.dpdk.org (Postfix) with ESMTPS id F1C9440041
 for <dev@dpdk.org>; Mon, 21 Dec 2026 08:21:46 +0100 (CET)
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-03 (Coremail) with SMTP id rQCowABHmGOD0yhreYOPAA--.14010S3;
 Mon, 21 Dec 2026 15:21:42 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: dev@dpdk.org
Subject: [PATCH] event/cnxk: add plt_io_wmb() before GET_WORK0 doorbell in WFE
 path
Date: Mon, 21 Dec 2026 07:21:39 -0000
Message-ID: <179783769962.7822.8069926611031883375@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: rQCowABHmGOD0yhreYOPAA--.14010S3
X-Coremail-Antispam: 1UD129KBjvJXoWxJF17Xw4DuF1kGr48Aw4xZwb_yoWruryfpF
 Z5ArW7tr4vqFW8tr1vyF1UWF1rG395KF93Grn5G3ySva98JrWIkFWDKF17ZaykKwsavrn8
 tayUC34SgrZxXa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUPFb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
 8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kE
 wVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x
 0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF
 7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
 xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2
 jsIE14v26F4j6r4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK67
 AK6r4xMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAF
 wI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUJVWUXwCIc4
 0Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AK
 xVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Cr0_Gr
 1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUqAsg
 DUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-Mailman-Approved-At: Mon, 21 Dec 2026 13:06:53 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When `RTE_ARM_USE_WFE` is enabled on ARM64, both the Clang (`lines 259-273`) and GCC (`lines 284-298`) paths of `cn10k_sso_hws_get_work()` issue an unordered `plt_write64(..., ws->base + SSOW_LF_GWS_OP_GET_WORK0)` (`rte_write64_relaxed`) without a preceding `plt_io_wmb()` (`dmb oshst`). In contrast, the non-WFE fallback (`lines 275-279`, `300-305`) executes `caspal` with release-acquire semantics (`l` + `a`).

(Note: the same `RTE_ARM_USE_WFE` pattern is present in `drivers/event/cnxk/cn20k_worker.h`.)

Affected Location:
- Repository: `DPDK/dpdk` (commit `ddb3b0c47d172d951b1b3660e8acd754a6a92eb0`, identical to upstream HEAD)
- File: `drivers/event/cnxk/cn10k_worker.h` (`cn10k_sso_hws_get_work`, lines 259-298)

```c
#if defined(RTE_ARM_USE_WFE)
	plt_write64(gw.u64[0], ws->base + SSOW_LF_GWS_OP_GET_WORK0);
	asm volatile(PLT_CPU_FEATURE_PREAMBLE
		     "		ldp %[x0], %[x1], [%[tag_loc]]	\n"
		     ...
		     "done%=:						\n"
		     "		dmb ld					\n"
```

Verification:
- `clang-18 18.1.3` (`--target=aarch64-linux-gnu -O2 -S`) and `aarch64-linux-gnu-gcc 13.3.0` (`-O2 -S`) on `repro.c`:
  - Without `plt_io_wmb()`, a normal memory store (`str w9, [x3]`) is followed directly by the relaxed MMIO write `str x2, [x0]` with no store barrier in between.
  - Adding `dmb oshst` (`plt_io_wmb()`) emits `dmb oshst` between the prior normal store and the MMIO doorbell write.
- `herd7 7.58` AArch64 litmus model (`repro.litmus`):
  - Without `dmb oshst` (`str` to normal memory followed by `str` to doorbell and trailing `dmb ld`): `Observation DPDK_CN10K_WFE_A64_Bug Sometimes 1 3` (`1:X0=1; 1:X2=0;`).
  - With `dmb oshst` before the doorbell write: `Observation DPDK_CN10K_WFE_A64_Fix Never 0 3`.

Full DPDK tree builds (`RTE_ARM_USE_WFE`) and CN10K hardware runs were not executed in this environment.

## Impact

When built with `RTE_ARM_USE_WFE` enabled, prior normal-memory packet or descriptor writes performed while holding the previous event tag are not ordered before the `SSOW_LF_GWS_OP_GET_WORK0` doorbell write, which signals the SSO hardware to release/reschedule the workslot.

## Suggested Fix

Insert `plt_io_wmb();` before `plt_write64(gw.u64[0], ws->base + SSOW_LF_GWS_OP_GET_WORK0);` in both `RTE_ARM_USE_WFE` branches of `cn10k_sso_hws_get_work()` in `drivers/event/cnxk/cn10k_worker.h` (and consider the same in `cn20k_worker.h`). Note that GitHub Issues are disabled on `DPDK/dpdk`, so submission should go through DPDK Bugzilla or `dev@dpdk.org`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/event/cnxk/cn10k_worker.h b/drivers/event/cnxk/cn10k_worker.h
--- a/drivers/event/cnxk/cn10k_worker.h
+++ b/drivers/event/cnxk/cn10k_worker.h
@@ -257,6 +257,7 @@
 	register uint64_t x0 __asm("x0") = (uint64_t)gw.u64[0];
 	register uint64_t x1 __asm("x1") = (uint64_t)gw.u64[1];
 #if defined(RTE_ARM_USE_WFE)
+	plt_io_wmb();
 	plt_write64(gw.u64[0], ws->base + SSOW_LF_GWS_OP_GET_WORK0);
 	asm volatile(PLT_CPU_FEATURE_PREAMBLE
 		     "		ldp %[x0], %[x1], [%[tag_loc]]	\n"
@@ -282,6 +283,7 @@
 	gw.u64[1] = x1;
 #else
 #if defined(RTE_ARM_USE_WFE)
+	plt_io_wmb();
 	plt_write64(gw.u64[0], ws->base + SSOW_LF_GWS_OP_GET_WORK0);
 	asm volatile(PLT_CPU_FEATURE_PREAMBLE
 		     "		ldp %[wdata], %H[wdata], [%[tag_loc]]	\n"

--- repro.c ---
#include <stdint.h>
static inline void plt_write64(uint64_t val, volatile void *addr) {
    asm volatile("str %x[val], [%x[addr]]" : : [val] "r"(val), [addr] "r"(addr));
}
void get_work_wfe_buggy(volatile void *op, volatile void *wqe, uint64_t gw0, int *pkt, uint64_t *out) {
    *pkt = 1;
    uint64_t x0 = gw0, x1 = 0;
    plt_write64(gw0, op);
    asm volatile(
        "ldp %[x0], %[x1], [%[tag_loc]]\n"
        "dmb ld\n"
        : [x0] "+r"(x0), [x1] "+r"(x1)
        : [tag_loc] "r"(wqe)
        : "memory");
    out[0] = x0; out[1] = x1;
}
void get_work_wfe_fixed(volatile void *op, volatile void *wqe, uint64_t gw0, int *pkt, uint64_t *out) {
    *pkt = 1;
    uint64_t x0 = gw0, x1 = 0;
    asm volatile("dmb oshst" ::: "memory");
    plt_write64(gw0, op);
    asm volatile(
        "ldp %[x0], %[x1], [%[tag_loc]]\n"
        "dmb ld\n"
        : [x0] "+r"(x0), [x1] "+r"(x1)
        : [tag_loc] "r"(wqe)
        : "memory");
    out[0] = x0; out[1] = x1;
}

--- repro.litmus ---
AArch64 DPDK_CN10K_WFE_A64_Bug
{ 0:X1=pkt; 0:X3=gws; 1:X1=pkt; 1:X3=gws; }
 P0          | P1          ;
 MOV W0,#1   | LDR W0,[X3] ;
 STR W0,[X1] | DMB OSH     ;
 STR W0,[X3] | LDR W2,[X1] ;
 DMB LD      |             ;
exists (1:X0=1 /\ 1:X2=0)


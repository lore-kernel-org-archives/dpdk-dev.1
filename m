Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC4C606A33F
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:08:16 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 51073401E9;
	Mon, 21 Dec 2026 13:07:05 +0100 (CET)
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
 by mails.dpdk.org (Postfix) with ESMTPS id C41984018B
 for <dev@dpdk.org>; Mon, 21 Dec 2026 03:06:33 +0100 (CET)
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-01 (Coremail) with SMTP id qwCowAAHzeyZiShr4Y14AA--.209S6;
 Mon, 21 Dec 2026 10:06:29 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: dev@dpdk.org
Subject: [PATCH] event/cnxk: add missing memory clobber to cn9k get_work
 inline asm
Date: Mon, 21 Dec 2026 02:06:17 -0000
Message-ID: <179781877769.3536156.8128026380988728885@otcaix.iscas.ac.cn>
X-Mailer: git-send-email
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: qwCowAAHzeyZiShr4Y14AA--.209S6
X-Coremail-Antispam: 1UD129KBjvJXoWxXF4kJFW8Aw1xtF13Jw4fKrg_yoW5KFW7pF
 ZakayjkF42yrW8AryIgF48XrnrGa95WFZ8KrZrAwsa9a95Xr18A397GF42qrykCr4FyFyU
 trWUK3yfKrZxXF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUPIb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
 8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Jrv_JF4l8cAvFVAK0II2c7xJM28C
 jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI
 8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280
 aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
 AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0E
 x4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY02
 Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAq
 x4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1j6r
 15MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF
 7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxV
 WUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07bo
 qXLUUUUU=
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

The three AArch64 asm volatile blocks in cn9k_sso_hws_dual_get_work,
cn9k_sso_hws_get_work, and cn9k_sso_hws_get_work_empty
(drivers/event/cnxk/cn9k_worker.h, lines 228-242, 277-292, and 325-339)
issue ldr/str and dmb ld without a "memory" clobber.

Without "memory", the compiler does not treat the inline asm block as a
compiler memory barrier, allowing non-wqp-dependent loads and stores in
inlined callers to be reordered across dmb ld or reused from before the
barrier.

Add : "memory" to all three extended inline asm statements.

Verification:
- aarch64-linux-gnu-gcc 13.3.0 -O2 -S: without "memory", a post-dmb ld
  global read was folded into lsl w0, w4, 1 from the pre-barrier read; with
  "memory", the post-barrier load is preserved.
- clang-18 18.1.3 --target=3Daarch64-linux-gnu -O2 -S: "memory" prevents
  reordering the shared load ahead of the output store.
- Standalone repro.c under qemu-aarch64: exits 10 without "memory",
  0 with "memory".
- git apply --check succeeds on commit ddb3b0c47d17.
- Full DPDK build and CN9K hardware testing were not run.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---

Notes (reproducer):

--- repro.c ---
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <unistd.h>

static int g_done =3D 0;

static void *watchdog(void *arg) {
    (void)arg;
    usleep(150000);
    printf("FAIL: load hoisted across dmb ld asm without memory clobber\n");
    fflush(stdout);
    _exit(10);
}

static void *setter(void *arg) {
    (void)arg;
    usleep(15000);
    g_done =3D 1;
    return NULL;
}

__attribute__((noinline)) static void poll_work(uint64_t *tag_loc, uint64_t *=
wqp_loc) {
    uint64_t tag, wqp, mbuf;
    while (!g_done) {
#if BUGGY
        asm volatile(
            "ldr %[tag], [%[tag_loc]]\n"
            "ldr %[wqp], [%[wqp_loc]]\n"
            "dmb ld\n"
            "sub %[mbuf], %[wqp], #0x80\n"
            : [tag] "=3D&r"(tag), [wqp] "=3D&r"(wqp), [mbuf] "=3D&r"(mbuf)
            : [tag_loc] "r"(tag_loc), [wqp_loc] "r"(wqp_loc));
#else
        asm volatile(
            "ldr %[tag], [%[tag_loc]]\n"
            "ldr %[wqp], [%[wqp_loc]]\n"
            "dmb ld\n"
            "sub %[mbuf], %[wqp], #0x80\n"
            : [tag] "=3D&r"(tag), [wqp] "=3D&r"(wqp), [mbuf] "=3D&r"(mbuf)
            : [tag_loc] "r"(tag_loc), [wqp_loc] "r"(wqp_loc)
            : "memory");
#endif
    }
}

int main(void) {
    uint64_t dummy_tag =3D 0, dummy_wqp =3D 0x1000;
    pthread_t w, s;
    pthread_create(&w, NULL, watchdog, NULL);
    pthread_create(&s, NULL, setter, NULL);
    poll_work(&dummy_tag, &dummy_wqp);
    printf("PASS\n");
    return 0;
}


--- a/drivers/event/cnxk/cn9k_worker.h
+++ b/drivers/event/cnxk/cn9k_worker.h
@@ -239,7 +239,8 @@
 		     : [tag_loc] "r"(base + SSOW_LF_GWS_TAG),
 		       [wqp_loc] "r"(base + SSOW_LF_GWS_WQP),
 		       [gw] "r"(dws->gw_wdata),
-		       [pong] "r"(pair_base + SSOW_LF_GWS_OP_GET_WORK0));
+		       [pong] "r"(pair_base + SSOW_LF_GWS_OP_GET_WORK0)
+		     : "memory");
 #else
 	gw.u64[0] =3D plt_read64(base + SSOW_LF_GWS_TAG);
 	while ((BIT_ULL(63)) & gw.u64[0])
@@ -289,7 +290,8 @@
 		     : [tag] "=3D&r"(gw.u64[0]), [wqp] "=3D&r"(gw.u64[1]),
 		       [mbuf] "=3D&r"(mbuf)
 		     : [tag_loc] "r"(ws->base + SSOW_LF_GWS_TAG),
-		       [wqp_loc] "r"(ws->base + SSOW_LF_GWS_WQP));
+		       [wqp_loc] "r"(ws->base + SSOW_LF_GWS_WQP)
+		     : "memory");
 #else
 	gw.u64[0] =3D plt_read64(ws->base + SSOW_LF_GWS_TAG);
 	while ((BIT_ULL(63)) & gw.u64[0])
@@ -336,7 +338,8 @@
 		     : [tag] "=3D&r"(gw.u64[0]), [wqp] "=3D&r"(gw.u64[1]),
 		       [mbuf] "=3D&r"(mbuf)
 		     : [tag_loc] "r"(base + SSOW_LF_GWS_TAG),
-		       [wqp_loc] "r"(base + SSOW_LF_GWS_WQP));
+		       [wqp_loc] "r"(base + SSOW_LF_GWS_WQP)
+		     : "memory");
 #else
 	gw.u64[0] =3D plt_read64(base + SSOW_LF_GWS_TAG);
 	while ((BIT_ULL(63)) & gw.u64[0])


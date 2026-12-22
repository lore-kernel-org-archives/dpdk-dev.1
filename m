Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B5E606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:35:08 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id EF1BF401E8;
	Tue, 22 Dec 2026 11:34:49 +0100 (CET)
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
 by mails.dpdk.org (Postfix) with ESMTPS id 956AC401BC
 for <dev@dpdk.org>; Tue, 22 Dec 2026 05:11:00 +0100 (CET)
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-03 (Coremail) with SMTP id rQCowADHUFxR+ClraI2gAA--.8466S2;
 Tue, 22 Dec 2026 12:10:57 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: dev@dpdk.org
Subject: [PATCH v2] event/cnxk: declare memory effects in CN9K get work
In-Reply-To: <179781877769.3536156.8128026380988728885@otcaix.iscas.ac.cn>
References: <179781877769.3536156.8128026380988728885@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 04:10:57 +0000
Message-ID: <179791265713.1456897.6643247815158103187@otcaix.iscas.ac.cn>
X-CM-TRANSID: rQCowADHUFxR+ClraI2gAA--.8466S2
X-Coremail-Antispam: 1UD129KBjvJXoW7WFyruw1rWrWxWryfGw1Utrb_yoW8KF13pF
 ZYkFWYkrWj9w40yF1qkF48Jr18GayrXFZ8Kry7Aw4S9395WryxAan7Kw47Xr90kr1ftFW2
 qrWjqrW7AF9xAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUvFb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
 A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
 82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAw
 Av7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkI
 ecxEwVAFwVW8XwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c
 02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jr0_
 JrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
 CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
 6r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvj
 xUkFdyUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-Mailman-Approved-At: Tue, 22 Dec 2026 11:34:47 +0100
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

The three Arm get-work asm blocks pass addresses in registers.
Their memory accesses are invisible to the compiler. The DMB in
the instruction stream does not constrain compiler scheduling
of ordinary memory accesses around the block.

Add a memory clobber to each block. The instruction sequences
and the non-Arm paths are unchanged. No CN9K hardware was tested.

Fixes: e239e0d3faf7 ("event/cnxk: add SSO HW device operations")
Cc: stable@dpdk.org
Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
v2: Drop the source snapshot reference and add Fixes and stable Cc.

Please disregard the exit codes in the original threaded example.
The reader and writer used a non-atomic flag without synchronization.
Adding a compiler clobber does not make that test valid.

I rechecked the three asm blocks in compile-only functions with
AArch64 GCC 13.3 at -O2. Two stores to one global surrounded each
block. The compiler removed the first store in all three original
cases and retained it in all three patched cases. This demonstrates
the compiler effect only. I have no CN9K hardware failure to report.

diff --git a/drivers/event/cnxk/cn9k_worker.h b/drivers/event/cnxk/cn9k_worker.h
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
 	gw.u64[0] = plt_read64(base + SSOW_LF_GWS_TAG);
 	while ((BIT_ULL(63)) & gw.u64[0])
@@ -289,7 +290,8 @@
 		     : [tag] "=&r"(gw.u64[0]), [wqp] "=&r"(gw.u64[1]),
 		       [mbuf] "=&r"(mbuf)
 		     : [tag_loc] "r"(ws->base + SSOW_LF_GWS_TAG),
-		       [wqp_loc] "r"(ws->base + SSOW_LF_GWS_WQP));
+		       [wqp_loc] "r"(ws->base + SSOW_LF_GWS_WQP)
+		     : "memory");
 #else
 	gw.u64[0] = plt_read64(ws->base + SSOW_LF_GWS_TAG);
 	while ((BIT_ULL(63)) & gw.u64[0])
@@ -336,7 +338,8 @@
 		     : [tag] "=&r"(gw.u64[0]), [wqp] "=&r"(gw.u64[1]),
 		       [mbuf] "=&r"(mbuf)
 		     : [tag_loc] "r"(base + SSOW_LF_GWS_TAG),
-		       [wqp_loc] "r"(base + SSOW_LF_GWS_WQP));
+		       [wqp_loc] "r"(base + SSOW_LF_GWS_WQP)
+		     : "memory");
 #else
 	gw.u64[0] = plt_read64(base + SSOW_LF_GWS_TAG);
 	while ((BIT_ULL(63)) & gw.u64[0])


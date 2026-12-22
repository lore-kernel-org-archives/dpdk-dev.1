Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A02A606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:35:31 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 5143840220;
	Tue, 22 Dec 2026 11:34:52 +0100 (CET)
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
 by mails.dpdk.org (Postfix) with ESMTPS id 27F534018C
 for <dev@dpdk.org>; Tue, 22 Dec 2026 08:25:03 +0100 (CET)
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-05 (Coremail) with SMTP id zQCowACnB0HMJSprhC6WAA--.13823S2;
 Tue, 22 Dec 2026 15:25:00 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: dev@dpdk.org
Subject: [PATCH v2] event/cnxk: order stores before CN10K WFE get work
In-Reply-To: <179783769962.7822.8069926611031883375@otcaix.iscas.ac.cn>
References: <179783769962.7822.8069926611031883375@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 07:25:00 +0000
Message-ID: <179792430068.1990048.4684884903688570682@otcaix.iscas.ac.cn>
X-CM-TRANSID: zQCowACnB0HMJSprhC6WAA--.13823S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Cr48CF1xtry7trWfCr43trb_yoW8CF4fpF
 WSkFy7tr1ktayrWr1kGF1jgay5Way3tF98Kr1rKw17Za98Xr92kayxK3W7C3s8Krn3Cr42
 vw4q9rZIkrs8AFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUv2b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
 8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
 j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_Jr
 ylYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY
 02Avz4vE14v_GF4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxV
 Aqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1j
 6r15MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6x
 kF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AK
 xVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa
 7IU5G1vDUUUUU==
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

In the Arm WFE path, plt_write64() uses rte_write64_relaxed().
The load barrier after polling orders reads, but does not order
earlier stores before the request to GET_WORK0.

Add an I/O write barrier before the request in both compiler paths.
The non-WFE CASPAL path is unchanged. This is an ordering change
based on source and assembly inspection. No CN10K hardware failure
was reproduced.

Fixes: b8dbcbe8a57b ("event/cnxk: support power-saving during dequeue")
Cc: stable@dpdk.org
Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
v2: Shorten the log and add the introducing commit and stable Cc.

The CN20K WFE branches use the same relaxed write. I have not
verified the CN20K device ordering requirement, so this revision
stays limited to CN10K.

I compiled the worker with AArch64 GCC 13.3. With WFE enabled
only for the driver header, the probe gains dmb oshst before the
write. With WFE enabled globally, both the base and this revision
stop at the same nonconstant static assertions in rte_pause_64.h
(lines 169, 188 and 207). I did not change that common header.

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


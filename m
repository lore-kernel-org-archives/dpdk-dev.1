Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A21F5606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:08:46 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E55A04021D;
	Mon, 21 Dec 2026 13:07:08 +0100 (CET)
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
 by mails.dpdk.org (Postfix) with ESMTPS id D57FD4002B
 for <dev@dpdk.org>; Mon, 21 Dec 2026 13:03:41 +0100 (CET)
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-03 (Coremail) with SMTP id rQCowACHE18dFClrRvqSAA--.1435S10;
 Mon, 21 Dec 2026 19:57:34 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: dev@dpdk.org
Cc: sunyuechi@iscas.ac.cn
Subject: [BUG] eal/riscv: unguarded unaligned accesses in rte_memcpy.h
Date: Mon, 21 Dec 2026 19:57:34 +0800
Message-ID: <179785425452.688048.9614677893655996994@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: rQCowACHE18dFClrRvqSAA--.1435S10
X-Coremail-Antispam: 1UD129KBjvdXoWrtr17Jw4xXrW8XrWfCw1Utrb_yoWxurg_Za
 4kJwn8u3ykWw42yFsFqrZruF1rt3WrZryvqr4IqwsrGryxZr1jgwn0krW3Zw4fKF4Sqr1S
 vFZ3GryS9FWF9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUIcSsGvfJTRUUUbgkYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
 6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
 IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW8JVW5JwA2ocxC64kIII0Yj41l84x0
 c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2
 IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2
 jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082
 IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv
 7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02
 Avz4vE14v_Gw4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAq
 x4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r
 17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF
 7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxV
 W8Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuY
 vjxUyvPSUUUUU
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In lib/eal/riscv/include/rte_memcpy.h (when RTE_ARCH_RISCV_MEMCPY is
enabled), rte_mov16/32/48 (lines 34-60) cast arbitrary `uint8_t *` pointers
to `__uint128_t *`, and rte_memcpy_lt16() (lines 81-99) casts them directly
to `uint64_t *`, `uint32_t *`, and `uint16_t *` without checking alignment
or using unaligned/packed accessors.

In addition to C strict-aliasing and alignment UB, on RISC-V targets
without transparent misaligned scalar access (`Zicclsm`), this causes
unaligned access faults (SIGBUS) on unaligned buffers.

Using `rte_unaligned_uint{16,32,64}_t` (or `memcpy()` as rte_mov64/128/256
already do) avoids both alignment faults and UB.


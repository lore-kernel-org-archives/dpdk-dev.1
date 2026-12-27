Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ACDB606A337
	for <dpdk-dev@archiver.kernel.org>; Sun, 27 Dec 2026 13:44:35 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 55D7F401B8;
	Sun, 27 Dec 2026 14:44:33 +0100 (CET)
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
 by mails.dpdk.org (Postfix) with ESMTPS id D3FC24018C
 for <dev@dpdk.org>; Sun, 27 Dec 2026 14:44:30 +0100 (CET)
Received: from ar (unknown [42.177.189.4])
 by APP-05 (Coremail) with SMTP id zQCowACH6kM5FjFrXZ4AAQ--.29219S2;
 Sun, 27 Dec 2026 21:44:27 +0800 (CST)
From: Sun Yuechi <sunyuechi@iscas.ac.cn>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	dev@dpdk.org
Subject: Re: [BUG] eal/riscv: unguarded unaligned accesses in rte_memcpy.h
Date: Sun, 27 Dec 2026 21:44:25 +0800
Message-ID: <20261227134425.1204892-1-sunyuechi@iscas.ac.cn>
In-Reply-To: <179790806015.1290947.6950624529559740164@otcaix.iscas.ac.cn>
References: <179790806015.1290947.6950624529559740164@otcaix.iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: zQCowACH6kM5FjFrXZ4AAQ--.29219S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
 VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUU5K7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E
 6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
 kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8I
 cVCY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87
 Iv6xkF7I0E14v26r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
 w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
 vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1l
 42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJV
 WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAK
 I48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r
 4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY
 6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x0JUywZ7UUUUU=
X-CM-SenderInfo: 5vxq53phfkxq5lvft2wodfhubq/1tbiBgYOAmsw0F9LegAAsp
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

Hi Yang and Stephen,

I tried using fixed-size memcpy() calls to avoid the unaligned accesses.
The fix comes at some performance cost. With -march=rva23u64, the
fixed version is slower than memcpy() on V100 but still faster on SG2044.

I'm fine with either fixing or removing it. ARM64 has the same code,
but I don't have the hardware to benchmark the fix there.

Thanks,
Yuechi


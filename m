Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2758606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=amicon.ru header.i=@amicon.ru header.a=rsa-sha256 header.s=mail header.b=YOWkDaHX
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id EF1C6401F1;
	Tue, 15 Dec 2026 11:20:38 +0100 (CET)
Received: from pmg.amicon.ru (unknown [77.108.111.100])
 by mails.dpdk.org (Postfix) with ESMTPS id 74B17400D2;
 Mon, 14 Dec 2026 15:34:24 +0100 (CET)
Received: from pmg.amicon.ru (localhost.localdomain [127.0.0.1])
 by pmg.amicon.ru (Proxmox) with ESMTP id C55F3101B2E;
 Mon, 14 Dec 2026 17:34:23 +0300 (MSK)
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
DKIM-Signature: v=1; a=rsa-sha256; d=amicon.ru; s=mail; c=simple/simple;
 t=1797258863; h=from:subject:to:date:message-id;
 bh=Av8UFFqnXE6NzermWNfjF2vUW2cV4wyCW2LJSk6iUu0=;
 b=YOWkDaHXmzXb5Tkf2JUUUP/7WW3TobmWBL1w9kTvDzXC7z9c/Y2Qsii/Eb+srU33sKEF59MCZbj
 rETkwgOMv3BPlRRQsPrYHAdb0XZ4l2DiV550+aFqJ/Ks6yP4JXqjVgQnZFIdOiG86VI9HqrINmiBj
 Dgri4SmsEbyd2Ow7AaSHXNSg1DFnSMm3gnVLtJ8y7PMGGHTuNRAfDyNcBuuBdT4XRIs+wNLekoo4V
 WItccD1MPIn6zpedK4713la2L6oUA3HB3V8N39+d2lX6Yi4SiQx+0lNT+ZhfRv9xKaQGmgUNY8K2Y
 TLtA57GB9tEwNrrEigiAwTSP71/xykaUA/Lw==
From: Artem Novikov <naa@amicon.ru>
To: <dev@dpdk.org>
CC: <anatoly.burakov@intel.com>, <bruce.richardson@intel.com>,
 <stable@dpdk.org>, <rrv@amicon.ru>, <haa@amicon.ru>, Artem Novikov
 <naa@amicon.ru>
Subject: [PATCH v2] net/e1000/base: fix silent Shadow RAM write timeout
Date: Mon, 14 Dec 2026 17:34:16 +0300
Message-ID: <20261214143416.492525-1-naa@amicon.ru>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207080634.2677702-1-naa@amicon.ru>
References: <20261207080634.2677702-1-naa@amicon.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Tue, 15 Dec 2026 11:20:34 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In __e1000_write_nvm_srwr(), ret_val is initialized to E1000_SUCCESS and
is only ever assigned E1000_SUCCESS again, inside the EEWR completion
poll loop, when the E1000_NVM_RW_REG_DONE bit is observed. If the write
never completes and the poll loop exhausts all attempts, ret_val is left
unchanged at E1000_SUCCESS.

As a result the timeout check "if (ret_val != E1000_SUCCESS)" is always
false, the "Shadow RAM write EEWR timed out" message is dead code, and
the function returns success to its caller even though the NVM write did
not complete. The Shadow RAM is then left in an inconsistent state with
no error reported.

Set ret_val to -E1000_ERR_NVM at the start of each word iteration, so
that only an observed completion clears it, matching the equivalent
kernel igc driver. The timeout is now reported to the caller.

Fixes: 7346f78b4f32 ("net/e1000/base: copy i225 code into e1000")
Cc: stable@dpdk.org

Signed-off-by: Aleksandr Khromov <haa@amicon.ru>
Signed-off-by: Artem Novikov <naa@amicon.ru>
---
v2: Add Aleksandr Khromov's Signed-off-by. No code changes.

 drivers/net/intel/e1000/base/e1000_i225.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/intel/e1000/base/e1000_i225.c b/drivers/net/intel/e1000/base/e1000_i225.c
index 0077696464..2d642de12e 100644
--- a/drivers/net/intel/e1000/base/e1000_i225.c
+++ b/drivers/net/intel/e1000/base/e1000_i225.c
@@ -614,6 +614,7 @@ static s32 __e1000_write_nvm_srwr(struct e1000_hw *hw, u16 offset, u16 words,
 	}
 
 	for (i = 0; i < words; i++) {
+		ret_val = -E1000_ERR_NVM;
 		eewr = ((offset + i) << E1000_NVM_RW_ADDR_SHIFT) |
 			(data[i] << E1000_NVM_RW_REG_DATA) |
 			E1000_NVM_RW_REG_START;


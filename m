Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D66606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon,  7 Dec 2026 08:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amicon.ru header.i=@amicon.ru header.a=rsa-sha256 header.s=mail header.b=hfChsHCk
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3D5D1402D6;
	Mon,  7 Dec 2026 09:35:48 +0100 (CET)
Received: from pmg.amicon.ru (unknown [77.108.111.100])
 by mails.dpdk.org (Postfix) with ESMTPS id 08BC040264;
 Mon,  7 Dec 2026 09:06:44 +0100 (CET)
Received: from pmg.amicon.ru (localhost.localdomain [127.0.0.1])
 by pmg.amicon.ru (Proxmox) with ESMTP id 285EE10174B;
 Mon, 07 Dec 2026 11:06:42 +0300 (MSK)
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
DKIM-Signature: v=1; a=rsa-sha256; d=amicon.ru; s=mail; c=simple/simple;
 t=1796630801; h=from:subject:to:date:message-id;
 bh=dwXrVj/2qbnYFYQ8MA+wG6M/0KVd8habDlvQUZ2S/nM=;
 b=hfChsHCkAxzz36eMJP9tKODz0SjgYg3UpApkPD2opBlvdiCoMq+Om2I7owOIaaZgLvK9enDw9xg
 XWJMDLAlSLJXpON9XaxxtRb7hiPSTHBjknl2wBWiDSOyZFqgHO1yCVpf+JBG6m2idDEYVo+EBVoST
 0v0qP/tTCNCJWvLickLrUTI8kAySF+inJ+9l06nfE8WlBdj/eB+J4L497scrF+7+51blws3TYUumx
 GThyCifBBVDAS7YPluxtURE2fmRjdcLXGCKnVuOkN7NRTavE0e78PTe80Q6XeOe4QyxB6Nvx7X6p7
 ieYb1lpKSfEajxIuQJddiWwze8NpRnHn6L/w==
From: Artem Novikov <naa@amicon.ru>
To: <dev@dpdk.org>
CC: <anatoly.burakov@intel.com>, <bruce.richardson@intel.com>,
 <stable@dpdk.org>, <rrv@amicon.ru>, Artem Novikov <naa@amicon.ru>
Subject: [PATCH] net/e1000/base: fix silent Shadow RAM write timeout
Date: Mon, 7 Dec 2026 11:06:34 +0300
Message-ID: <20261207080634.2677702-1-naa@amicon.ru>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Mon, 07 Dec 2026 09:35:47 +0100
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

Signed-off-by: Artem Novikov <naa@amicon.ru>
---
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
-- 
2.43.0



Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3169C606A337
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=amicon.ru header.i=@amicon.ru header.a=rsa-sha256 header.s=mail header.b=Mv7IhK14
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 13852401E5;
	Tue, 15 Dec 2026 11:20:38 +0100 (CET)
Received: from pmg.amicon.ru (unknown [77.108.111.100])
 by mails.dpdk.org (Postfix) with ESMTPS id 96BE6400D2;
 Mon, 14 Dec 2026 15:27:58 +0100 (CET)
Received: from pmg.amicon.ru (localhost.localdomain [127.0.0.1])
 by pmg.amicon.ru (Proxmox) with ESMTP id DE544101B8F;
 Mon, 14 Dec 2026 17:27:57 +0300 (MSK)
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
DKIM-Signature: v=1; a=rsa-sha256; d=amicon.ru; s=mail; c=simple/simple;
 t=1797258477; h=from:subject:to:date:message-id;
 bh=x0EnEQHtXHkVlN0Vn1ymXMjIHTdEZ6IyKmIzGtx70Do=;
 b=Mv7IhK14tMR5UU5YP7xGPvsPlnkPQsAWxQbHigXOgQa5WHxoEUXAwLZGz3wSH9DrBqMh6S7qP+s
 3zH95j+NvIAaiF+34GburTxrmmAApktj7FyIU5r3KXQwfwlzabFukKgisdGqA45mAgjvwBj6DSS6+
 LwdZHb8IFLx8JZdS1HDfa3hhc07tT2trbqbwpaDLGUKbHKnwSn3uxmtkp68Mre+vrm3cdQW+z6Q+i
 Kl78T6cB3uNdCI6lqvJahbwWJVMXFuChtShnkHgop9st5vl98NWlG4CIwSpO4spGDrptkbljMzi7D
 IHvqQNpHcjAv95d/o1BjDKnz6rTKRkyksfTw==
From: Artem Novikov <naa@amicon.ru>
To: <bruce.richardson@intel.com>
CC: <dev@dpdk.org>, <stable@dpdk.org>, <rrv@amicon.ru>, <abaranov@amicon.ru>, 
 <sdl.dpdk@linuxtesting.org>, Artem Novikov <naa@amicon.ru>
Subject: [PATCH v2 2/2] net/e1000/base: propagate PCH2 multicast PHY errors
Date: Mon, 14 Dec 2026 17:27:45 +0300
Message-ID: <20261214142745.491533-2-naa@amicon.ru>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214142745.491533-1-naa@amicon.ru>
References: <20261210082754.12413-1-naa@amicon.ru>
 <20261214142745.491533-1-naa@amicon.ru>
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

The PCH2 multicast callback can leave the PHY multicast table
partially programmed when a register write fails. The multicast
address API still reports success.

Return PHY access and write errors through the multicast callback.
Restore the wakeup register settings after a write failure and release
the PHY semaphore. Preserve the write error if restoration also fails.

Restore the original wakeup settings if enabling access fails after
the register write is attempted. Keep the error that triggered the
restore attempt.

Fixes: 38db3f7f50bd ("e1000: update base driver")
Cc: stable@dpdk.org

Signed-off-by: Andrey Baranov <abaranov@amicon.ru>
Signed-off-by: Artem Novikov <naa@amicon.ru>
---
v2: Add Andrey Baranov's Signed-off-by. No code changes.

 drivers/net/intel/e1000/base/e1000_ich8lan.c | 25 +++++++++++++-------
 drivers/net/intel/e1000/base/e1000_phy.c     | 12 ++++++++--
 2 files changed, 26 insertions(+), 11 deletions(-)

diff --git a/drivers/net/intel/e1000/base/e1000_ich8lan.c b/drivers/net/intel/e1000/base/e1000_ich8lan.c
index cb22a78df5..a5a9914007 100644
--- a/drivers/net/intel/e1000/base/e1000_ich8lan.c
+++ b/drivers/net/intel/e1000/base/e1000_ich8lan.c
@@ -2198,6 +2198,7 @@ e1000_update_mc_addr_list_pch2lan(struct e1000_hw *hw, u8 *mc_addr_list,
 				 u32 mc_addr_count)
 {
 	u16 phy_reg = 0;
+	s32 disable_ret_val;
 	int i;
 	s32 ret_val;
 
@@ -2207,26 +2208,32 @@ e1000_update_mc_addr_list_pch2lan(struct e1000_hw *hw, u8 *mc_addr_list,
 
 	ret_val = hw->phy.ops.acquire(hw);
 	if (ret_val)
-		return E1000_SUCCESS;
+		return ret_val;
 
 	ret_val = e1000_enable_phy_wakeup_reg_access_bm(hw, &phy_reg);
 	if (ret_val)
 		goto release;
 
 	for (i = 0; i < hw->mac.mta_reg_count; i++) {
-		hw->phy.ops.write_reg_page(hw, BM_MTA(i),
-					   (u16)(hw->mac.mta_shadow[i] &
-						 0xFFFF));
-		hw->phy.ops.write_reg_page(hw, (BM_MTA(i) + 1),
-					   (u16)((hw->mac.mta_shadow[i] >> 16) &
-						 0xFFFF));
+		ret_val = hw->phy.ops.write_reg_page(hw, BM_MTA(i),
+				(u16)(hw->mac.mta_shadow[i] & 0xFFFF));
+		if (ret_val != E1000_SUCCESS)
+			goto disable;
+
+		ret_val = hw->phy.ops.write_reg_page(hw, BM_MTA(i) + 1,
+				(u16)((hw->mac.mta_shadow[i] >> 16) & 0xFFFF));
+		if (ret_val != E1000_SUCCESS)
+			goto disable;
 	}
 
-	e1000_disable_phy_wakeup_reg_access_bm(hw, &phy_reg);
+disable:
+	disable_ret_val = e1000_disable_phy_wakeup_reg_access_bm(hw, &phy_reg);
+	if (ret_val == E1000_SUCCESS)
+		ret_val = disable_ret_val;
 
 release:
 	hw->phy.ops.release(hw);
-	return E1000_SUCCESS;
+	return ret_val;
 }
 
 /**
diff --git a/drivers/net/intel/e1000/base/e1000_phy.c b/drivers/net/intel/e1000/base/e1000_phy.c
index c66ae44e7a..ca3438c9e4 100644
--- a/drivers/net/intel/e1000/base/e1000_phy.c
+++ b/drivers/net/intel/e1000/base/e1000_phy.c
@@ -3551,13 +3551,21 @@ s32 e1000_enable_phy_wakeup_reg_access_bm(struct e1000_hw *hw, u16 *phy_reg)
 	if (ret_val) {
 		DEBUGOUT2("Could not write PHY register %d.%d\n",
 			  BM_PORT_CTRL_PAGE, BM_WUC_ENABLE_REG);
-		return ret_val;
+		goto restore;
 	}
 
 	/* Select Host Wakeup Registers page - caller now able to write
 	 * registers on the Wakeup registers page
 	 */
-	return e1000_set_page_igp(hw, (BM_WUC_PAGE << IGP_PAGE_SHIFT));
+	ret_val = e1000_set_page_igp(hw, (BM_WUC_PAGE << IGP_PAGE_SHIFT));
+	if (ret_val == E1000_SUCCESS)
+		return E1000_SUCCESS;
+
+restore:
+	if (e1000_disable_phy_wakeup_reg_access_bm(hw, phy_reg) !=
+			E1000_SUCCESS)
+		DEBUGOUT("Could not roll back PHY wakeup register access\n");
+	return ret_val;
 }
 
 /**


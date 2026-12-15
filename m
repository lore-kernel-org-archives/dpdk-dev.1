Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23996606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 03:50:27 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 22950401A4;
	Tue, 15 Dec 2026 04:50:19 +0100 (CET)
Received: from out28-53.mail.aliyun.com (out28-53.mail.aliyun.com
 [115.124.28.53])
 by mails.dpdk.org (Postfix) with ESMTPS id A89DC400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 04:50:16 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.5169419|-1; CH=green; DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.137768-0.00277598-0.859456;
 FP=10614913496211009479|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033037034254; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=4; RT=4; SR=0; TI=SMTPD_---.kO82qXD_1797306612; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kO82qXD_1797306612 cluster:ay29) by smtp.aliyun-inc.com;
 Tue, 15 Dec 2026 11:50:12 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v1 1/2] net/nbl: flush Leonis mailbox writes with readback
Date: Tue, 15 Dec 2026 11:50:00 +0800
Message-ID: <20261215035002.930103-2-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215035002.930103-1-dimon.zhao@nebula-matrix.com>
References: <20261215035002.930103-1-dimon.zhao@nebula-matrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Leonis mailbox register write helper waits 400 us after each
MMIO write. Read back the register just written to flush the posted
write and remove the fixed wait.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c | 3 ++-
 drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.h | 1 -
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c b/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c
index 9e89a3be5f..f92ac96fc8 100644
--- a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c
+++ b/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c
@@ -21,7 +21,8 @@ static inline void nbl_mbx_wr32(void *priv, u64 reg, u32 value)
 	struct nbl_hw_mgt *hw_mgt = (struct nbl_hw_mgt *)priv;
 
 	rte_write32(rte_cpu_to_le_32(value), ((hw_mgt)->mailbox_bar_hw_addr + (reg)));
-	rte_delay_us(NBL_DELAY_MIN_TIME_FOR_REGS);
+	/* Flush the posted mailbox write. */
+	rte_read32(hw_mgt->mailbox_bar_hw_addr + reg);
 }
 
 static void nbl_hw_read_mbx_regs(struct nbl_hw_mgt *hw_mgt, u64 reg,
diff --git a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.h b/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.h
index fc276e83d6..7a88d87fd4 100644
--- a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.h
+++ b/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.h
@@ -13,7 +13,6 @@
 #define NBL_MAILBOX_QINFO_CFG_TX_TABLE_ADDR	(0x20)
 #define NBL_MAILBOX_QINFO_CFG_DBG_TABLE_ADDR	(0x30)
 
-#define NBL_DELAY_MIN_TIME_FOR_REGS		400
 #define NBL_NOTIFY_DELAY_MIN_TIME_FOR_REGS	200
 
 /* mailbox BAR qinfo_cfg_rx_table */
-- 
2.53.0


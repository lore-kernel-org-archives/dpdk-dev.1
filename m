Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8256F606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 03:05:05 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1A3204024C;
	Wed, 16 Dec 2026 04:05:00 +0100 (CET)
Received: from out28-221.mail.aliyun.com (out28-221.mail.aliyun.com
 [115.124.28.221])
 by mails.dpdk.org (Postfix) with ESMTPS id D46CE40041
 for <dev@dpdk.org>; Wed, 16 Dec 2026 04:04:55 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.08816224|-1; CH=green;
 DM=|CONTINUE|false|; DS=CONTINUE|ham_alarm|0.0974845-0.00285713-0.899658;
 FP=15730505143355451079|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam011083006203; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=4; RT=4; SR=0; TI=SMTPD_---.kOuv6J5_1797390291; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kOuv6J5_1797390291 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 16 Dec 2026 11:04:51 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v2 1/2] net/nbl: flush Leonis mailbox writes once per table
Date: Wed, 16 Dec 2026 11:04:41 +0800
Message-ID: <20261216030442.1714097-2-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216030442.1714097-1-dimon.zhao@nebula-matrix.com>
References: <20261215035002.930103-2-dimon.zhao@nebula-matrix.com>
 <20261216030442.1714097-1-dimon.zhao@nebula-matrix.com>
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

Write the mailbox queue configuration DWORDs in order to the same
PCIe function. Read back the first configuration register after the
last write to flush the whole batch.

The last DWORD contains the queue reset and enable bits. Keep the
existing 400 us delay after the readback to give the device time to
apply the queue state before reprogramming or using the queue. The
mailbox doorbell issues one write followed by the existing 400 us
and 200 us delays.

Tested on Leonis M18120 with firmware 1.5.19 (build 20261118) and
nbl_core 26.09-2.97. Probed the native PF1 and one VF from each PF
twice to exercise mailbox queue reset and bring-up. PF/VF mailbox
requests completed with zero timeouts. Both PFs also passed
coexistence tests. Each of the five configurations forwarded 8192
packets per run with 1024 descriptors per queue in single-queue
and four-queue RSS tests.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 .../net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c  | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c b/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c
index 9e89a3be5f..3c2ce9fa5d 100644
--- a/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c
+++ b/drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c
@@ -21,7 +21,6 @@ static inline void nbl_mbx_wr32(void *priv, u64 reg, u32 value)
 	struct nbl_hw_mgt *hw_mgt = (struct nbl_hw_mgt *)priv;
 
 	rte_write32(rte_cpu_to_le_32(value), ((hw_mgt)->mailbox_bar_hw_addr + (reg)));
-	rte_delay_us(NBL_DELAY_MIN_TIME_FOR_REGS);
 }
 
 static void nbl_hw_read_mbx_regs(struct nbl_hw_mgt *hw_mgt, u64 reg,
@@ -41,11 +40,15 @@ static void nbl_hw_write_mbx_regs(struct nbl_hw_mgt *hw_mgt, u64 reg,
 {
 	u32 i = 0;
 
-	if (len % 4)
+	if (!len || len % sizeof(u32))
 		return;
 
-	for (i = 0; i < len / 4; i++)
+	for (i = 0; i < len / sizeof(u32); i++)
 		nbl_mbx_wr32(hw_mgt, reg + i * sizeof(u32), *(u32 *)(data + i * sizeof(u32)));
+
+	/* Flush the table writes before waiting for the queue state change. */
+	nbl_mbx_rd32(hw_mgt, reg);
+	rte_delay_us(NBL_DELAY_MIN_TIME_FOR_REGS);
 }
 
 static void nbl_hw_update_tail_ptr(void *priv, u16 notify_qid, u16 tail_ptr)
@@ -135,6 +138,7 @@ static void nbl_hw_update_mailbox_queue_tail_ptr(void *priv, u16 tail_ptr, u8 tx
 
 	rte_wmb();
 	nbl_mbx_wr32(hw_mgt, NBL_MAILBOX_NOTIFY_ADDR, value);
+	rte_delay_us(NBL_DELAY_MIN_TIME_FOR_REGS);
 	rte_delay_us(NBL_NOTIFY_DELAY_MIN_TIME_FOR_REGS);
 }
 
-- 
2.53.0


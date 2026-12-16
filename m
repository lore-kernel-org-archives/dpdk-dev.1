Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5F9606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 03:04:58 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 3DE2540243;
	Wed, 16 Dec 2026 04:04:57 +0100 (CET)
Received: from out28-194.mail.aliyun.com (out28-194.mail.aliyun.com
 [115.124.28.194])
 by mails.dpdk.org (Postfix) with ESMTPS id B544440041
 for <dev@dpdk.org>; Wed, 16 Dec 2026 04:04:55 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.6825516|0.5108907; CH=green;
 DM=|SPAM|false|; DS=CONTINUE|ham_system_inform|0.020132-0.00328416-0.976584;
 FP=3413432875741848711|0|0|0|0|-1|-1|-1; HT=maildocker-contentspam033045005058;
 MF=dimon.zhao@nebula-matrix.com; NM=1; PH=DS; RN=4; RT=4; SR=0;
 TI=SMTPD_---.kOuv6JR_1797390291; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kOuv6JR_1797390291 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 16 Dec 2026 11:04:52 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v2 2/2] net/nbl: align Leonis Rx startup tail encoding
Date: Wed, 16 Dec 2026 11:04:42 +0800
Message-ID: <20261216030442.1714097-3-dimon.zhao@nebula-matrix.com>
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

The Rx startup notification places the packed ring wrap flag in
bit 0 of the tail field. Encode it in bit 15 of the 16-bit tail, so
it reaches bit 31 of the doorbell.

Initial provisioning fills the entire ring, resets the producer
index to zero and clears the AVAIL bit used for the wrap flag. The
startup notification therefore still writes the queue ID alone.

Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
---
 drivers/net/nbl/nbl_hw/nbl_txrx.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/nbl/nbl_hw/nbl_txrx.c b/drivers/net/nbl/nbl_hw/nbl_txrx.c
index 34e62fbb68..c488bb7052 100644
--- a/drivers/net/nbl/nbl_hw/nbl_txrx.c
+++ b/drivers/net/nbl/nbl_hw/nbl_txrx.c
@@ -445,11 +445,13 @@ static void nbl_res_txrx_update_rx_ring(void *priv, u16 index)
 	struct nbl_resource_mgt *res_mgt = (struct nbl_resource_mgt *)priv;
 	const struct nbl_hw_ops *hw_ops = NBL_RES_MGT_TO_HW_OPS(res_mgt);
 	struct nbl_res_rx_ring *rx_ring = NBL_RES_MGT_TO_RX_RING(res_mgt, index);
+	u16 tail_ptr;
+
+	tail_ptr = rx_ring->next_to_use |
+		   ((u16)!!(rx_ring->avail_used_flags & NBL_PACKED_DESC_F_AVAIL_BIT) << 15);
 
 	hw_ops->update_tail_ptr(NBL_RES_MGT_TO_HW_PRIV(res_mgt),
-				 rx_ring->notify_qid,
-				 ((!!(rx_ring->avail_used_flags & NBL_PACKED_DESC_F_AVAIL_BIT)) |
-				 rx_ring->next_to_use));
+				 rx_ring->notify_qid, tail_ptr);
 }
 
 static inline void nbl_fill_rx_ring(struct nbl_res_rx_ring *rxq,
-- 
2.53.0


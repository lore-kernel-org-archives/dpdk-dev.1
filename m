Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C275C606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 02:20:32 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C06F0401BE;
	Tue, 15 Dec 2026 03:20:17 +0100 (CET)
Received: from out28-134.mail.aliyun.com (out28-134.mail.aliyun.com
 [115.124.28.134])
 by mails.dpdk.org (Postfix) with ESMTPS id A27A1400FE;
 Tue, 15 Dec 2026 03:20:14 +0100 (CET)
X-Alimail-AntiSpam: AC=SUSPECT; BC=0.6051963|-1; BR=01201311R881b1; CH=blue;
 DM=|SUSPECT|false|;
 DS=CONTINUE|ham_regular_dialog|0.0103412-0.00152149-0.988137;
 FP=3413718731585203335|0|0|0|0|-1|-1|-1; HT=maildocker-contentspam033024148021;
 MF=dimon.zhao@nebula-matrix.com; NM=1; PH=DS; RN=5; RT=5; SR=0;
 TI=SMTPD_---.kO21O.i_1797301209; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kO21O.i_1797301209 cluster:ay29) by smtp.aliyun-inc.com;
 Tue, 15 Dec 2026 10:20:10 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>, stable@dpdk.org,
 Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen <sam.chen@nebula-matrix.com>
Subject: [PATCH v1 1/2] net/nbl: fix Rx doorbell tail encoding
Date: Tue, 15 Dec 2026 10:19:57 +0800
Message-ID: <20261215021958.866961-2-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215021958.866961-1-dimon.zhao@nebula-matrix.com>
References: <20261215021958.866961-1-dimon.zhao@nebula-matrix.com>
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

The existing Leonis Rx doorbell format uses bits 16 to 30 for the
producer index and bit 31 for the wrap flag. At queue startup, the
driver incorrectly ORs the wrap flag into bit 0 of the tail value.
This can corrupt the producer index and leaves the wrap bit clear.

Shift the wrap flag to bit 15 of the tail value before encoding the
doorbell.

Fixes: edeb40df98cb ("net/nbl: support device start and stop")
Cc: stable@dpdk.org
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


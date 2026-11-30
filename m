Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C323D606A325
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 11:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=peresvet.it header.i=@peresvet.it header.a=rsa-sha256 header.s=mail header.b=Y86HqQ9G
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6F11640656;
	Mon, 30 Nov 2026 12:07:37 +0100 (CET)
Received: from forward500e.mail.yandex.net (forward500e.mail.yandex.net
 [93.77.172.85]) by mails.dpdk.org (Postfix) with ESMTPS id 415C640288
 for <dev@dpdk.org>; Mon, 30 Nov 2026 12:07:35 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-71
 (mail-nwsmtp-smtp-production-main-71.yp-c.yandex.net)
 by forward500e.mail.yandex.net (postfix) with ESMTPS id 59F9EC0255;
 Mon, 30 Nov 2026 14:07:34 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-71 with ESMTPSA id
 U7k3N8CcPeA0-mbGm7akH; Mon, 30 Nov 2026 14:07:33 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=peresvet.it; s=mail;
 t=1796036854; bh=kJT2Xi6V7SbK1LUHq3ez9abRN7XQTSkbnACwv6v/kXA=;
 h=Subject:Message-ID:Date:In-Reply-To:Cc:References:To:From;
 b=Y86HqQ9GXBYsVY65Df8C5K48dUPadFY/CitEf4GHktJRDnl2ABCf+uCfgaBmz1Bhy
 DdlMg4Bz/qQ9sbIRVCmUumtsNo7f22A6FiI731z7Yeoebtks7vqO1u8bJ7SsESAUfc
 0vEhNgmSe2j28K5J6td9kIIe9ijbuB8HhMwrrr2k=
Authentication-Results: mail-nwsmtp-smtp-production-main-71;
 dkim=pass header.i=@peresvet.it
From: "Daniil Bobryshev (daniil@peresvet.it)" <daniil@peresvet.it>
To: dev@dpdk.org
Cc: Dariusz Sosnowski <dsosnowski@nvidia.com>,
 Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao <bingz@nvidia.com>,
 Ori Kam <orika@nvidia.com>, Suanming Mou <suanmingm@nvidia.com>,
 Matan Azrad <matan@nvidia.com>
Date: Mon, 30 Nov 2026 14:03:29 +0300
Message-ID: <179603660915.82721.5234028174368692742@peresvet.it>
Subject: [PATCH v2 2/2] net/mlx5: add helper to check Rx CQE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
In-Reply-To: <179603660915.82721.5070254488054742299@peresvet.it>
References: <20261119203447.41203-2-daniil@peresvet.it>
 <179603660915.82721.5070254488054742299@peresvet.it>
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daniil Bobryshev <daniil@peresvet.it>

The Rx burst and rx_queue_count() pick the CQE validity check by the
CQE compression layout of the queue: the validity iteration count in
the enhanced layout, the owner bit otherwise. Both open-code the same
ternary.

Move it into mlx5_rxq_check_cqe() and use the helper in
mlx5_rx_poll_len() and rx_queue_count(). The CQ size is passed by the
caller, as for check_cqe(), so the Rx burst keeps using the value it
already has.

No functional change.

Signed-off-by: Daniil Bobryshev <daniil@peresvet.it>
---
v2:
- new patch: helper for the Rx CQE check, as discussed for v1.

The helper is a plain inline function, as the coding style asks for new
code. Built with gcc 13.3 for x86_64, it is inlined into both callers.

 drivers/net/mlx5/mlx5_rx.c |  8 ++------
 drivers/net/mlx5/mlx5_rx.h | 26 ++++++++++++++++++++++++++
 2 files changed, 28 insertions(+), 6 deletions(-)

diff --git a/drivers/net/mlx5/mlx5_rx.c b/drivers/net/mlx5/mlx5_rx.c
index f55b96aeb..d3d23e3b0 100644
--- a/drivers/net/mlx5/mlx5_rx.c
+++ b/drivers/net/mlx5/mlx5_rx.c
@@ -94,9 +94,7 @@ rx_queue_count(struct mlx5_rxq_data *rxq)
 		cq_ci = rxq->cq_ci;
 	}
 	cqe = &(*rxq->cqes)[cq_ci & cqe_cnt];
-	while ((rxq->cqe_comp_layout ?
-		check_cqe_iteration(cqe, rxq->cqe_n, cq_ci) :
-		check_cqe(cqe, cqe_n, cq_ci)) != MLX5_CQE_STATUS_HW_OWN) {
+	while (mlx5_rxq_check_cqe(rxq, cqe, cqe_n, cq_ci) != MLX5_CQE_STATUS_HW_OWN) {
 		int8_t op_own;
 		unsigned int n;
 
@@ -797,9 +795,7 @@ mlx5_rx_poll_len(struct mlx5_rxq_data *rxq, volatile struct mlx5_cqe *cqe,
 			int8_t op_own;
 			uint32_t cq_ci;
 
-			ret = (rxq->cqe_comp_layout) ?
-				check_cqe_iteration(cqe, rxq->cqe_n, rxq->cq_ci) :
-				check_cqe(cqe, cqe_n, rxq->cq_ci);
+			ret = mlx5_rxq_check_cqe(rxq, cqe, cqe_n, rxq->cq_ci);
 			if (unlikely(ret != MLX5_CQE_STATUS_SW_OWN)) {
 				if (unlikely(ret == MLX5_CQE_STATUS_ERR ||
 					     rxq->err_state)) {
diff --git a/drivers/net/mlx5/mlx5_rx.h b/drivers/net/mlx5/mlx5_rx.h
index 0d1eee61b..dca0defee 100644
--- a/drivers/net/mlx5/mlx5_rx.h
+++ b/drivers/net/mlx5/mlx5_rx.h
@@ -346,6 +346,32 @@ void mlx5_rxq_sync_cq(struct mlx5_rxq_data *rxq);
 
 static int mlx5_rxq_mprq_enabled(struct mlx5_rxq_data *rxq);
 
+/**
+ * Check whether Rx CQE is valid, with the check matching the CQE compression
+ * layout of the queue: validity iteration count in the enhanced layout,
+ * owner bit otherwise.
+ *
+ * @param rxq
+ *   Pointer to Rx queue structure.
+ * @param cqe
+ *   Pointer to CQE.
+ * @param cqes_n
+ *   Size of completion queue.
+ * @param ci
+ *   Consumer index.
+ *
+ * @return
+ *   The CQE status.
+ */
+static inline enum mlx5_cqe_status
+mlx5_rxq_check_cqe(struct mlx5_rxq_data *rxq, volatile struct mlx5_cqe *cqe,
+		   const uint16_t cqes_n, const uint32_t ci)
+{
+	return rxq->cqe_comp_layout ?
+	       check_cqe_iteration(cqe, rxq->cqe_n, ci) :
+	       check_cqe(cqe, cqes_n, ci);
+}
+
 /**
  * Query LKey for an address on Rx. No need to flush local caches
  * as the Rx mempool database entries are valid for the lifetime of the queue.
-- 
2.54.0 (Apple Git-157)


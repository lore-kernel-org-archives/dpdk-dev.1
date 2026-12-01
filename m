Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF656606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ji4Pqo9+
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 69F3C40647;
	Tue,  1 Dec 2026 12:01:22 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by mails.dpdk.org (Postfix) with ESMTPS id 179EF40289;
 Tue,  1 Dec 2026 12:01:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796122880; x=1827658880;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=08TGAlQh+EwLYVlsb974TQ3M9bdxVvX95hwnKKtsFGg=;
 b=ji4Pqo9+dbtOOZ200LW+KyUoO+pu1eptmU8LyHx9yAmM0JU+ekRzwOdD
 EgxvbBtJwsPBF/wqDmFG4t3V6uHdMA/0+B1U0NMUQZneH32L6WvyQ/0FD
 cPvRQlqMtyCMWf1//+WYyP2tCbxVudD/IFW/qsAx7jNuWBXYHDQCaaWWb
 pZx9jeYw0Riq6WbqhjDNz7KTf8a5dcG7fG676MnC2kZ0viVdit/ctpPKb
 LNdFDjNR7XGhepyKpYqhTs9mjpYpaqoFnGczdx7xtUJKH8l8YDMscTDYG
 tT6g0H7fn5OSOtw8CqGbrVldOqlk+2T3Rj+2QoyBTtdyuIYd1mFhvckgg Q==;
X-CSE-ConnectionGUID: z11yuQHFRHO0u5k1dVvtDw==
X-CSE-MsgGUID: xwH8/qKzTyKQOZDFWV2MEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4839254"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4839254"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:01:20 -0800
X-CSE-ConnectionGUID: lKx/KwhLRxSQZw6fKb4E7w==
X-CSE-MsgGUID: 0l7NYbsIRp+1KF8AKzScvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13055223"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa004.jf.intel.com with ESMTP; 01 Dec 2026 03:01:18 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH v2 1/9] net/ixgbe: fix Tx mbuf leak on queue stop
Date: Tue,  1 Dec 2026 10:55:12 +0000
Message-Id: <ddae8d3dde138b92fe5b2df80b469ebbffaf9b02.1796122038.git.anurag.mandal@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1796122038.git.anurag.mandal@intel.com>
References: <cover.1796122038.git.anurag.mandal@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the common scalar Tx path frees mbufs during
descriptor cleanup, ci_txq_release_all_mbufs() only
frees the entries between last_desc_cleaned + 1 and
tx_tail - 1 for non-vector queues, and then clears
the whole software ring.

ixgbe pmd does not use the common scalar Tx path.
Its full-featured Tx function frees an mbuf only
when the ring slot is reused, and its simple Tx
function never updates last_desc_cleaned.
Once the ring has wrapped, completed (full-featured)
or in-flight (simple) mbufs outside that window are
dropped without being freed.
Up to a ring of mbufs is leaked per Tx queue on every
queue stop, port stop and queue release, which
exhausts the mempool after repeated stop/start cycles.

Free every non-NULL software ring entry for the scalar
paths, as was done earlier.
The vector path keeps using the common helper.

Fixes: bfe024981f41 ("net/intel: optimize for fast-free hint")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
---
 drivers/net/intel/ixgbe/ixgbe_rxtx.c | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/drivers/net/intel/ixgbe/ixgbe_rxtx.c b/drivers/net/intel/ixgbe/ixgbe_rxtx.c
index 1901811883..49295b5dc8 100644
--- a/drivers/net/intel/ixgbe/ixgbe_rxtx.c
+++ b/drivers/net/intel/ixgbe/ixgbe_rxtx.c
@@ -2482,11 +2482,33 @@ ixgbe_tx_free_swring(struct ci_tx_queue *txq)
 		rte_free(txq->sw_ring);
 }
 
+static void __rte_cold
+ixgbe_tx_queue_release_mbufs(struct ci_tx_queue *txq)
+{
+	uint16_t i;
+
+	if (txq->use_vec_entry) {
+		ci_txq_release_all_mbufs(txq, false);
+		return;
+	}
+
+	if (txq->sw_ring == NULL)
+		return;
+
+	/* scalar paths only overwrite or NULL an entry after freeing it */
+	for (i = 0; i < txq->nb_tx_desc; i++) {
+		if (txq->sw_ring[i].mbuf != NULL) {
+			rte_pktmbuf_free_seg(txq->sw_ring[i].mbuf);
+			txq->sw_ring[i].mbuf = NULL;
+		}
+	}
+}
+
 static void __rte_cold
 ixgbe_tx_queue_release(struct ci_tx_queue *txq)
 {
 	if (txq != NULL && txq->ops != NULL) {
-		ci_txq_release_all_mbufs(txq, false);
+		ixgbe_tx_queue_release_mbufs(txq);
 		txq->ops->free_swring(txq);
 		rte_free(txq->rs_last_id);
 		rte_memzone_free(txq->mz);
@@ -3465,7 +3487,7 @@ ixgbe_dev_clear_queues(struct rte_eth_dev *dev)
 		struct ci_tx_queue *txq = dev->data->tx_queues[i];
 
 		if (txq != NULL) {
-			ci_txq_release_all_mbufs(txq, false);
+			ixgbe_tx_queue_release_mbufs(txq);
 			txq->ops->reset(txq);
 			dev->data->tx_queue_state[i] = RTE_ETH_QUEUE_STATE_STOPPED;
 		}
@@ -5754,7 +5776,7 @@ ixgbe_dev_tx_queue_stop(struct rte_eth_dev *dev, uint16_t tx_queue_id)
 	}
 
 	if (txq->ops != NULL) {
-		ci_txq_release_all_mbufs(txq, false);
+		ixgbe_tx_queue_release_mbufs(txq);
 		txq->ops->reset(txq);
 	}
 	dev->data->tx_queue_state[tx_queue_id] = RTE_ETH_QUEUE_STATE_STOPPED;
-- 
2.25.1


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEEC606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 13:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DQAYmHDB
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 03F7B40647;
	Sun, 29 Nov 2026 14:58:40 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by mails.dpdk.org (Postfix) with ESMTPS id 8CF7840272;
 Sun, 29 Nov 2026 14:58:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795960718; x=1827496718;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=AJ3qE9zMHVqdZK1Yswe6wet4Rh1VEkCoLDtrIDmG9sA=;
 b=DQAYmHDBodP9hEnbV1EPvunUWoQGDixatJa6BxRqNxugiWpwqmbAJTDU
 AYjaEI7QELEYiKD8OF17oXWYaDcf4ekTKSpZDcOjMoKjWvCJqjZOds2Zk
 xmg1rcMBPma6OXC/Cy4dxQiEaF3ifz8THi1VPCchr0hXhFXZFKYzJUpcj
 XVkOR8YUdMWig/bML60ixfeQLiBMQhW+Ii0xH5LaTIMnd+Z3VTqbYeJw8
 wwSOWlw/oGbWZ/JcuVg51/HsniSDJ+xdC8L11yIJ7W/Aa/q8BRCsj0om+
 IJZoGSSENEKEdimcUkFxx23t0g5gqTqMtrS5+nfm6Ab4AAPOyOF/+9iad g==;
X-CSE-ConnectionGUID: lYJLX9NnR9uq5K72OnTwYg==
X-CSE-MsgGUID: qWPJXbTNRK2yF2mclU79Ig==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4707252"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4707252"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 05:58:37 -0800
X-CSE-ConnectionGUID: XSgwWTSgSDuIKtRHf785kg==
X-CSE-MsgGUID: we2JVNi1Tr+FkfgMQEeM8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; d="scan'208";a="12775233"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa006.jf.intel.com with ESMTP; 29 Nov 2026 05:58:34 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH 1/8] net/ixgbe: fix Tx mbuf leak on queue stop
Date: Sun, 29 Nov 2026 13:53:06 +0000
Message-Id: <611993e4018655985cedd37c70c2bc61b1d9669c.1795959867.git.anurag.mandal@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1795959867.git.anurag.mandal@intel.com>
References: <cover.1795959867.git.anurag.mandal@intel.com>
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


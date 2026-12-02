Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7613606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 12:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R6IqIocL
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AF13040611;
	Wed,  2 Dec 2026 13:57:01 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by mails.dpdk.org (Postfix) with ESMTPS id BB1F5402D5;
 Wed,  2 Dec 2026 13:57:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796216222; x=1827752222;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=z9l1uI5Hb/96JQw07HUfbv9Eznc5i7RUb/ytfXeKsB0=;
 b=R6IqIocLfQcVSqDigPKN5H30iE8rp1oCuILJGitrtKuHUuRh4QkuGWUc
 5yOZOS1EdhCIkveZWmgBqLgzKnXiOyCfjG7jx8z1EJ4pvYeEr4os2Yfqe
 /ba1IwcnjnAaRkiWqNRCSsFRHMRd+7uboPM1U+FEZZINJE9FvtxtyWT86
 PmspqBb6kckc6pAlf0c6KZEJwL6WUSgQhxZuCI4ylzb5I17Qqwsd13S3y
 EXPMKpSOb1yODnqs3fimQQpzgKKd9R2cTBYxMZl4KcPCuCqgGvONyAJDI
 D3ZFBG9SVVMpNNt7ODJcZXD4ZTimouuuT5an4ApnRE9PUZx1/cCEXW5wG A==;
X-CSE-ConnectionGUID: jXMt8MRBQ6OD2XuqomghZg==
X-CSE-MsgGUID: we8/lGqhSt+Fp7/41fZy3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5105040"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5105040"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:57:01 -0800
X-CSE-ConnectionGUID: 8zM7C9C9S5aYAr/HDOeYzA==
X-CSE-MsgGUID: XKb5IpHKTNabm4Fc3lrAsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13747943"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by fmviesa002.fm.intel.com with ESMTP; 02 Dec 2026 04:56:58 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: dawid.wesierski@intel.com, manoj.kumar.subbarao@intel.com,
 anatoly.burakov@intel.com, stable@dpdk.org
Subject: [PATCH v1 1/4] net/ice: fix Tx time queue stop with pending packets
Date: Wed,  2 Dec 2026 18:26:20 +0530
Message-ID: <20261202125623.3662084-2-soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202125623.3662084-1-soumyadeep.hore@intel.com>
References: <20261202125623.3662084-1-soumyadeep.hore@intel.com>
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

Disabling a Tx time queue while packets are still waiting for their
launch time leaves the device Tx time engine stuck. Tx time
transmission then stays broken in later runs, even after a PF reset;
only a core reset recovers it. This is hit by stopping the port right
after transmitting, e.g. quitting testpmd during txonly forwarding.

Wait for the hardware to send the pending packets before disabling
the Tx time queue, bounded by the maximum Tx time horizon. In Tx time
mode the queue head stops on the last sent descriptor, so the queue
is drained once the head is at most one descriptor behind the tail.

Fixes: 0b6ff09a1f19 ("net/intel: support Tx packet pacing for E830")
Cc: stable@dpdk.org

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 drivers/net/intel/ice/ice_rxtx.c | 17 +++++++++++++++++
 drivers/net/intel/ice/ice_rxtx.h |  3 +++
 2 files changed, 20 insertions(+)

diff --git a/drivers/net/intel/ice/ice_rxtx.c b/drivers/net/intel/ice/ice_rxtx.c
index 4016e5f8d4..cacfdbadd5 100644
--- a/drivers/net/intel/ice/ice_rxtx.c
+++ b/drivers/net/intel/ice/ice_rxtx.c
@@ -1189,6 +1189,23 @@ ice_tx_queue_stop(struct rte_eth_dev *dev, uint16_t tx_queue_id)
 
 	if (txq->tsq != NULL && txq->tsq->ts_flag > 0) {
 		struct ice_aqc_ena_dis_txtime_qgrp txtime_pg;
+		uint16_t head = 0, pending = 0;
+		uint32_t wait_us;
+
+		/* Disabling with launch times still pending wedges the Tx time engine */
+		for (wait_us = 0; wait_us < ICE_TXTIME_DRAIN_TIMEOUT_US;
+		     wait_us += ICE_TXTIME_DRAIN_POLL_US) {
+			head = (ICE_READ_REG(hw, QTX_COMM_HEAD(txq->reg_idx)) &
+				QTX_COMM_HEAD_HEAD_M) % txq->nb_tx_desc;
+			pending = (txq->tx_tail + txq->nb_tx_desc - head) % txq->nb_tx_desc;
+			/* In Tx time mode the head stops on the last sent descriptor */
+			if (pending <= 1)
+				break;
+			rte_delay_us(ICE_TXTIME_DRAIN_POLL_US);
+		}
+		if (wait_us >= ICE_TXTIME_DRAIN_TIMEOUT_US)
+			PMD_DRV_LOG(WARNING, "Tx queue %u: Tx time queue drain timed out, %u descriptors pending",
+				    tx_queue_id, pending);
 
 		status = ice_aq_ena_dis_txtimeq(hw, q_ids[0], 1, 0, &txtime_pg, NULL);
 		if (status != ICE_SUCCESS) {
diff --git a/drivers/net/intel/ice/ice_rxtx.h b/drivers/net/intel/ice/ice_rxtx.h
index abbcee9fe0..150e147df5 100644
--- a/drivers/net/intel/ice/ice_rxtx.h
+++ b/drivers/net/intel/ice/ice_rxtx.h
@@ -37,6 +37,9 @@
 
 #define ICE_TXTIME_TX_DESC_IDX_M	RTE_GENMASK32(12, 0)
 #define ICE_TXTIME_STAMP_M		RTE_GENMASK32(31, 13)
+/* Longer than the 19-bit, 128 ns Tx time horizon (~67 ms) */
+#define ICE_TXTIME_DRAIN_TIMEOUT_US	100000
+#define ICE_TXTIME_DRAIN_POLL_US	100
 #define ICE_REQ_DESC_MULTIPLE	32
 
 #define ICE_RX_MAX_BURST CI_RX_MAX_BURST
-- 
2.43.0


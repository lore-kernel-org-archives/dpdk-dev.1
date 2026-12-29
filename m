Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1355B606A683
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 07:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PiJ3LcUd
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 3DE13400FF;
	Tue, 29 Dec 2026 08:53:48 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by mails.dpdk.org (Postfix) with ESMTPS id 979A8400EC;
 Tue, 29 Dec 2026 08:53:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798530827; x=1830066827;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=FvLPyT1oP0DIKPtRqvii0kyTXtFdBfq/tNdKyx46FJU=;
 b=PiJ3LcUdkw3N40d6tuNSu9Mc2TG5laET1e83CRztP+j/7ntwjQZeuxdT
 G6BXE7t8ECmrb3JD7vamvWzmz4m6EIbv8ug3AV+MvGRmEnsB2AI3CRgS3
 oMR9O1tymN/O6mG5pI9DDw1zvId4cWaQwV4IsdJ86Vtrty/xGEMZrf8Tq
 AR/iOI36N7Ed7HYbqZ2oj5TboaQbgoleEwnBx2UbCz3TkQxCV9l74WdyW
 UFUHyIJ6TjKgh9gNVCfz5GLfjQAu/ELZIPRTCrgPtbEEdK05QqUlaUg85
 YmoGXW5Gf/mgiKRsSgLPzLbXHRr60MJmwDCJ70b6r7qyUxsuowfETcMZT w==;
X-CSE-ConnectionGUID: 0llLKsGRSUutIAGkSa2LFw==
X-CSE-MsgGUID: fDktFbpRQiuDsLC1qAu+aQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7522320"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7522320"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 23:53:44 -0800
X-CSE-ConnectionGUID: LyHL3ZxYTlGQnaeagmtZlw==
X-CSE-MsgGUID: xmsmJYjrQRu6vJfL+rCmbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20727857"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by fmviesa007.fm.intel.com with ESMTP; 28 Dec 2026 23:53:42 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com,
	stable@dpdk.org
Subject: [PATCH v1] net/e1000: fix igc IEEE1588 Rx timestamp flag and queue
Date: Tue, 29 Dec 2026 13:23:38 +0530
Message-ID: <20261229075339.1121203-1-soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Rx paths save the packet timestamp for
rte_eth_timesync_read_rx_timestamp() but never set the IEEE1588
timestamp flag, so applications checking it, such as testpmd in
ieee1588 forwarding mode, rejected every PTP packet. Also, the
scattered Rx path set the timesync queue id on the last segment instead
of the returned first segment.

Set RTE_MBUF_F_RX_IEEE1588_TMST where the timestamp is saved, and set
the timesync field on the first segment.

Fixes: 4f6fbbf6f17d ("net/igc: support IEEE 1588 PTP")
Cc: stable@dpdk.org

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 drivers/net/intel/e1000/igc_txrx.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/intel/e1000/igc_txrx.c b/drivers/net/intel/e1000/igc_txrx.c
index dca66c3c2c..8993de138a 100644
--- a/drivers/net/intel/e1000/igc_txrx.c
+++ b/drivers/net/intel/e1000/igc_txrx.c
@@ -370,6 +370,7 @@ igc_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts, uint16_t nb_pkts)
 			rxq->rx_timestamp = (uint64_t)ts[3] * NSEC_PER_SEC +
 					ts[2];
 			rxm->timesync = rxq->queue_id;
+			rxm->ol_flags |= RTE_MBUF_F_RX_IEEE1588_TMST;
 		}
 
 		/*
@@ -600,7 +601,8 @@ igc_recv_scattered_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 					uint32_t *, -IGC_TS_HDR_LEN);
 			rxq->rx_timestamp = (uint64_t)ts[3] * NSEC_PER_SEC +
 					ts[2];
-			rxm->timesync = rxq->queue_id;
+			first_seg->timesync = rxq->queue_id;
+			first_seg->ol_flags |= RTE_MBUF_F_RX_IEEE1588_TMST;
 		}
 
 		/*
-- 
2.43.0


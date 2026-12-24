Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B7A606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 07:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YUQ0e2xh
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E0E0D40392;
	Thu, 24 Dec 2026 08:20:21 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by mails.dpdk.org (Postfix) with ESMTPS id 93F624029E;
 Thu, 24 Dec 2026 08:20:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798096820; x=1829632820;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=q8B4iQM8s0vWO3+5k1v/hPur/ah28wnX9EGn4mNJN3Y=;
 b=YUQ0e2xh2+3VXCUknY6fp5o4VcnjF1mFM8JURVMK9NVFm/NhygEBdfYJ
 32hWyhUMq1jnPN8dgCQR1L70Qu61EPD8HJCExiIiB5dJp0UuNoz5bLzEh
 PxsmppT3zwNKFgI8TCXhR7FI2d24VRmwj4W8vEzS9gYwzumnORBXWu/zK
 12meSqRgRuol/uBSvt3ySlCOBOaZqf/dzrfrtoGoppNXj7NOp7gEQfNQT
 SulVWnnPOwjtUYySVaUk5k+i5vW1GFS/7oIKzozP3iUauhaQ8tKX08DzU
 AFVsoEhuwGYab8MckUH9jjJR85g/ptNpP/AwK6bTbCFFzmOTBVg+PIQBP w==;
X-CSE-ConnectionGUID: 9k1IqnkqTGSPmKNdcPaEMA==
X-CSE-MsgGUID: 1EN+R8GqTRitD4PS3g5gaw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7212009"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7212009"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 23:20:18 -0800
X-CSE-ConnectionGUID: rJxgZX1QQlmXr3obe3JN9A==
X-CSE-MsgGUID: RZNungKST36ZbYzDXzPDtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19350776"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa003.jf.intel.com with ESMTP; 23 Dec 2026 23:20:16 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com,
	stable@dpdk.org
Subject: [PATCH v1] net/ice: fix IEEE1588 timestamp flag in scalar Rx
Date: Thu, 24 Dec 2026 12:50:14 +0530
Message-ID: <20261224072014.3721614-1-soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The scalar and scattered Rx paths set the IEEE1588 PTP flag and the
mbuf timesync field for PTP packets, but not the IEEE1588 timestamp
flag, which only the bulk allocation Rx path set. Applications checking
it, such as testpmd in ieee1588 forwarding mode, rejected every PTP
packet received on these paths.

Set RTE_MBUF_F_RX_IEEE1588_TMST when the descriptor timestamp is valid,
as the bulk allocation path does.

Fixes: 646dcbe6c701 ("net/ice: support IEEE 1588 PTP")
Cc: stable@dpdk.org

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 drivers/net/intel/ice/ice_rxtx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/intel/ice/ice_rxtx.c b/drivers/net/intel/ice/ice_rxtx.c
index 4016e5f8d4..444eaba4a6 100644
--- a/drivers/net/intel/ice/ice_rxtx.c
+++ b/drivers/net/intel/ice/ice_rxtx.c
@@ -2408,6 +2408,8 @@ ice_recv_scattered_pkts(void *rx_queue,
 			   rte_le_to_cpu_32(rxd.wb.flex_ts.ts_high);
 			first_seg->timesync = rxq->queue_id;
 			pkt_flags |= RTE_MBUF_F_RX_IEEE1588_PTP;
+			if (rxd.wb.time_stamp_low & ICE_PTP_TS_VALID)
+				pkt_flags |= RTE_MBUF_F_RX_IEEE1588_TMST;
 		}
 #endif
 		first_seg->ol_flags |= pkt_flags;
@@ -2899,6 +2901,8 @@ ice_recv_pkts(void *rx_queue,
 			   rte_le_to_cpu_32(rxd.wb.flex_ts.ts_high);
 			rxm->timesync = rxq->queue_id;
 			pkt_flags |= RTE_MBUF_F_RX_IEEE1588_PTP;
+			if (rxd.wb.time_stamp_low & ICE_PTP_TS_VALID)
+				pkt_flags |= RTE_MBUF_F_RX_IEEE1588_TMST;
 		}
 #endif
 		rxm->ol_flags |= pkt_flags;
-- 
2.43.0


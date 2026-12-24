Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FDB606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 07:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ej7pVjs9
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id AFD34402D8;
	Thu, 24 Dec 2026 08:19:55 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by mails.dpdk.org (Postfix) with ESMTPS id 818FC40294;
 Thu, 24 Dec 2026 08:19:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798096794; x=1829632794;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=I/CBCx8gOI04pFztJWAbn2ZqqXAhOqZTIX29x9l5wuw=;
 b=Ej7pVjs9YVL6Gl/hhakHjsUf8kde3bK/H0mZG8sdLudURbfT1mMjytnJ
 ghZa9An6rcoX3c4p0dwqgkUVnPoolTtzeIac69KJSUp4FHrOEoTeFKVUE
 DOeDwL+FzXIRm9ZSjXbRgcd9HkPQAtilkhsGj8emFY8A6wEL5nFQYQZ7E
 labFFmJf/B6MFEeM0ct8ho4qD/WLJw3t1bhYjWXrxDdLsUtWnkvP7mdYn
 II1W0vpReU83PIodiA3bX7tXQWtO0mPlg6Y5s3BexY4jaBZTq50P/DqvG
 gzFkEWBSrRuDuS7m4YF2VQqByZmslJCJThK8myTNkfbHnTObTuqItvXld w==;
X-CSE-ConnectionGUID: jrKfcebrRtm/VOd4dDwvNQ==
X-CSE-MsgGUID: 9AwUGJB6QgeWxBy1XEMc2A==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7211974"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7211974"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 23:19:52 -0800
X-CSE-ConnectionGUID: aoe84exxSQOuo6WIN0JUXQ==
X-CSE-MsgGUID: cscg5nzZTRqODBEIlGJSPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19350746"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa003.jf.intel.com with ESMTP; 23 Dec 2026 23:19:50 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com,
	stable@dpdk.org
Subject: [PATCH v1] net/idpf: fix Rx timestamp queue of PTP packets
Date: Thu, 24 Dec 2026 12:49:45 +0530
Message-ID: <20261224071945.3721416-1-soumyadeep.hore@intel.com>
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

The Rx timestamp read selects the Rx queue with the index given by the
application, which is the mbuf timesync field for timesync applications
such as testpmd. But the idpf Rx paths never set this field, so the
timestamp of queue 0, or of a stale queue index left in the mbuf, was
read, possibly from a queue which does not exist.

Store the ethdev Rx queue index in the queue at setup, as queue_id is
the hardware queue id, and set the mbuf timesync field to it wherever
the IEEE1588 timestamp flag is set.

Fixes: 1c6e2737fd3e ("net/idpf: support timesync")
Cc: stable@dpdk.org

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 drivers/net/intel/idpf/idpf_common_rxtx.c | 6 +++++-
 drivers/net/intel/idpf/idpf_common_rxtx.h | 1 +
 drivers/net/intel/idpf/idpf_rxtx.c        | 1 +
 3 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/intel/idpf/idpf_common_rxtx.c b/drivers/net/intel/idpf/idpf_common_rxtx.c
index eb29024547..d007f2dcf7 100644
--- a/drivers/net/intel/idpf/idpf_common_rxtx.c
+++ b/drivers/net/intel/idpf/idpf_common_rxtx.c
@@ -785,8 +785,10 @@ idpf_dp_splitq_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 					   idpf_timestamp_dynfield_offset,
 					   rte_mbuf_timestamp_t *) = ts_ns;
 			first_seg->ol_flags |= idpf_timestamp_dynflag;
-			if (rx_desc->ts_low & VIRTCHNL2_RX_FLEX_TSTAMP_VALID)
+			if (rx_desc->ts_low & VIRTCHNL2_RX_FLEX_TSTAMP_VALID) {
 				rxm->ol_flags |= RTE_MBUF_F_RX_IEEE1588_TMST;
+				first_seg->timesync = rxq->ethdev_qid;
+			}
 		}
 
 		first_seg->ol_flags |= pkt_flags;
@@ -1277,6 +1279,7 @@ idpf_dp_singleq_recv_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 					   rte_mbuf_timestamp_t *) = ts_ns;
 			rxm->ol_flags |= idpf_timestamp_dynflag;
 			rxm->ol_flags |= RTE_MBUF_F_RX_IEEE1588_TMST;
+			rxm->timesync = rxq->ethdev_qid;
 		}
 
 		rx_pkts[nb_rx++] = rxm;
@@ -1416,6 +1419,7 @@ idpf_dp_singleq_recv_scatter_pkts(void *rx_queue, struct rte_mbuf **rx_pkts,
 					   rte_mbuf_timestamp_t *) = ts_ns;
 			first_seg->ol_flags |= idpf_timestamp_dynflag;
 			first_seg->ol_flags |= RTE_MBUF_F_RX_IEEE1588_TMST;
+			first_seg->timesync = rxq->ethdev_qid;
 		}
 
 		first_seg->ol_flags |= pkt_flags;
diff --git a/drivers/net/intel/idpf/idpf_common_rxtx.h b/drivers/net/intel/idpf/idpf_common_rxtx.h
index a4843c9f69..ebdf4be8d2 100644
--- a/drivers/net/intel/idpf/idpf_common_rxtx.h
+++ b/drivers/net/intel/idpf/idpf_common_rxtx.h
@@ -149,6 +149,7 @@ struct idpf_rx_queue {
 
 	uint16_t port_id;       /* device port ID */
 	uint16_t queue_id;      /* Rx queue index */
+	uint16_t ethdev_qid;    /* ethdev Rx queue index */
 	uint16_t rx_buf_len;    /* The packet buffer size */
 	uint16_t rx_hdr_len;    /* The header buffer size */
 	uint16_t max_pkt_len;   /* Maximum packet length */
diff --git a/drivers/net/intel/idpf/idpf_rxtx.c b/drivers/net/intel/idpf/idpf_rxtx.c
index 3bee388c17..6650210c5c 100644
--- a/drivers/net/intel/idpf/idpf_rxtx.c
+++ b/drivers/net/intel/idpf/idpf_rxtx.c
@@ -277,6 +277,7 @@ idpf_rx_queue_setup(struct rte_eth_dev *dev, uint16_t queue_idx,
 	rxq->nb_rx_desc = nb_desc;
 	rxq->rx_free_thresh = rx_free_thresh;
 	rxq->queue_id = vport->chunks_info.rx_start_qid + queue_idx;
+	rxq->ethdev_qid = queue_idx;
 	rxq->port_id = dev->data->port_id;
 	rxq->rx_deferred_start = rx_conf->rx_deferred_start;
 	rxq->rx_hdr_len = 0;
-- 
2.43.0


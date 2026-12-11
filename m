Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7361C606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 11:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VVLRMH9+
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6B80941109;
	Fri, 11 Dec 2026 12:58:21 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by mails.dpdk.org (Postfix) with ESMTPS id E0EEC402A4
 for <dev@dpdk.org>; Fri, 11 Dec 2026 12:58:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796990300; x=1828526300;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=vFUfOJT51j5cdKNWSn84tMSqIRgsh0lMyZ19fvjVdj0=;
 b=VVLRMH9+W6HBuWGi2byYrGi9NIKJj6xnLh9JBwC2jqv9Sg+aHSdpn2Ey
 Ni8elxdwJ8NF2Q92etOuQQ0I+tVSQUwXdcLH0ppECXo1PvjQlfc7JOO3A
 mQmAMXzwVofZMQaJE3//UWMbTEfHc6xhMNdY2hV5zx6xVcpjEMs79cjXU
 4rt4rNS9HLeQmZZIAvngh3K4xK1jBoSKJ7EcaOm9kzIZ1zRIjUWnSV36w
 GAAxEp56tvI1cXwh35cqphDVHQ5QDWjEqYA0lhCrjjZLck4VKU3s8qDIt
 qoN5YPyp3QEmQkkOzoF7ziYSi+V53UTzp7qiZ0CaAIdPef3dvv4ODSeR3 w==;
X-CSE-ConnectionGUID: 180ikthTRUW2nsF3vaNd2g==
X-CSE-MsgGUID: WsJ0O0egS0KOwZWYuN5sSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5988628"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5988628"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 03:58:19 -0800
X-CSE-ConnectionGUID: Jp4OPaQWQuykAmDfCFIMCQ==
X-CSE-MsgGUID: YPdjXR5XRmSHCIjxTqlUVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17497149"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by fmviesa012.fm.intel.com with ESMTP; 11 Dec 2026 03:58:16 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: dawid.wesierski@intel.com, manoj.kumar.subbarao@intel.com,
 Paul Greenwalt <paul.greenwalt@intel.com>, vladimir.medvedkin@intel.com
Subject: [PATCH v3 1/6] net/iavf/base: add VF Earliest TxTime First offload
 support
Date: Fri, 11 Dec 2026 17:28:02 +0530
Message-ID: <20261211115807.1047717-2-soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211115807.1047717-1-soumyadeep.hore@intel.com>
References: <20261211105607.553761-2-soumyadeep.hore@intel.com>
 <20261211115807.1047717-1-soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Paul Greenwalt <paul.greenwalt@intel.com>

Virtual Function (VF) Earliest TxTime First (ETF) hardware offload
support is available on E830 hardware.

Changes made to support VF ETF:

- VIRTCHNL_MAX_TXTIME_FETCH_TX_DESC accounts for the additional timestamp
  descriptors required when wrapping around the timestamp ring. This
  addresses a known hardware requirement when wrapping around the
  timestamp ring that can produce a malicious driver detection event.
- struct virtchnl_txq_info and struct virtchnl_vsi_queue_config_info have
  been updated to use a deprecated union for the ETF TxTime stamp.

Signed-off-by: Paul Greenwalt <paul.greenwalt@intel.com>
Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 drivers/net/intel/iavf/base/virtchnl.h | 30 +++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/drivers/net/intel/iavf/base/virtchnl.h b/drivers/net/intel/iavf/base/virtchnl.h
index c0d52ddd32..513e4b5d52 100644
--- a/drivers/net/intel/iavf/base/virtchnl.h
+++ b/drivers/net/intel/iavf/base/virtchnl.h
@@ -531,13 +531,36 @@ struct virtchnl_txq_info {
 	u16 vsi_id;
 	u16 queue_id;
 	u16 ring_len;		/* number of descriptors, multiple of 8 */
-	u16 headwb_enabled; /* deprecated with AVF 1.0 */
+	union {
+		u16 headwb_enabled; /* deprecated with AVF 1.0 */
+		u16 flags;	/* see virtchnl_txq_info_flags */
+	};
 	u64 dma_ring_addr;
-	u64 dma_headwb_addr; /* deprecated with AVF 1.0 */
+	union {
+		u64 dma_headwb_addr; /* deprecated with AVF 1.0 */
+		u64 dma_txtime_addr; /* address of the txtime buffer */
+	};
 };
 
 VIRTCHNL_CHECK_STRUCT_LEN(24, virtchnl_txq_info);
 
+/* virtchnl_txq_info_flags - definition of bits in the flags field of the
+ *			     virtchnl_txq_info structure.
+ *
+ * @VIRTCHNL_TXQ_FLAG_TXTIME_ENABLED: request to enable TXTIME offload
+ *
+ * Other flag bits are currently reserved and they may be extended in the
+ * future.
+ */
+enum virtchnl_txq_info_flags {
+	VIRTCHNL_TXQ_FLAG_TXTIME_ENABLED = BIT(0),
+};
+
+/* Additional timestamp descriptors are required when wrapping around the
+ * timestamp ring, to avoid a malicious driver detection (MDD) event.
+ */
+#define VIRTCHNL_MAX_TXTIME_FETCH_TX_DESC 16
+
 /* RX descriptor IDs (range from 0 to 63) */
 enum virtchnl_rx_desc_ids {
 	VIRTCHNL_RXDID_0_16B_BASE		= 0,
@@ -658,7 +681,8 @@ VIRTCHNL_CHECK_STRUCT_LEN(64, virtchnl_queue_pair_info);
 struct virtchnl_vsi_queue_config_info {
 	u16 vsi_id;
 	u16 num_queue_pairs;
-	u32 pad;
+	u16 txtime_txqs; /* bitmap of TX queues with txtime enabled */
+	u16 pad;
 	struct virtchnl_queue_pair_info qpair[1];
 };
 
-- 
2.43.0


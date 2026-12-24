Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDC7606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 07:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sg/Mob6Y
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E92F74029E;
	Thu, 24 Dec 2026 08:13:31 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by mails.dpdk.org (Postfix) with ESMTPS id 680C540236
 for <dev@dpdk.org>; Thu, 24 Dec 2026 08:13:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798096408; x=1829632408;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=vFUfOJT51j5cdKNWSn84tMSqIRgsh0lMyZ19fvjVdj0=;
 b=Sg/Mob6YksPN7I2qU59BdkTUbI2lgbO82//SKuJm/1vhd4gdITKTMKHA
 XpRvjA9cwn19WUNX7R7HzbHG0gEeUYpsIpfEDY564J5x8P81M1kQlYXrH
 H7LLsSfkw6vJNuhQtKqCq+rHxLTdeRhqMiKECbUKghrkowqIxioiiEE5j
 eTAX/8hwRETlFVM26W2yGu2GSP0PApw74WGkLZzLZiVmyupWO+ECsax3I
 vN6DHH3kRWTkGNOaK9nUpOQOQ1tVAo9r43NO0EUSzP8uIKrXI69tfXuNw
 rGcrOyV9GI2kAgyHurYwlb8BccHrtb10WbcFniPN2s7Q4MLJ3lOTRLsUI w==;
X-CSE-ConnectionGUID: ELY6dhK3S66ZLymUM0cwrA==
X-CSE-MsgGUID: XDYDQXAYRDuP6/nBJgsxsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7236085"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7236085"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 23:13:26 -0800
X-CSE-ConnectionGUID: LES03fpDSmyUv79K7N8wHQ==
X-CSE-MsgGUID: M72bHah0RaK3p0t5hPwJpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19244237"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa004.jf.intel.com with ESMTP; 23 Dec 2026 23:13:24 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com, Paul Greenwalt <paul.greenwalt@intel.com>,
 vladimir.medvedkin@intel.com
Subject: [PATCH v4 1/6] net/iavf/base: add VF Earliest TxTime First offload
 support
Date: Thu, 24 Dec 2026 12:43:11 +0530
Message-ID: <20261224071316.3715691-2-soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224071316.3715691-1-soumyadeep.hore@intel.com>
References: <20261211115807.1047717-7-soumyadeep.hore@intel.com>
 <20261224071316.3715691-1-soumyadeep.hore@intel.com>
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


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8A3606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 10:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NxtUcgs4
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C135540ED6;
	Fri, 11 Dec 2026 11:56:25 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by mails.dpdk.org (Postfix) with ESMTPS id EB74A40ED6
 for <dev@dpdk.org>; Fri, 11 Dec 2026 11:56:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796986582; x=1828522582;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=w5SwFvzrl2QX4x0iJHNVRLM1pHpCuhuSuuvIrH1cbhc=;
 b=NxtUcgs4csLVW3szcJfZZvLeuKlb5N7gFzDO7rkoEKRaErag1GLOyxTB
 vr0uvnr8Ewo8TtjQhWWBpzhQHxVbRfKgHchOsG277N2ezTQ2q2mqK18IY
 Sx5WDMDt3HZDlREiNFdprGYXkD6TpE+0+IgsmMcSfTJ2SREUl5qJg3Mii
 +o2XCBAxPQLWRzarYtFa8mrmJRix4TbmP/DsCL0z3ZsQsHKf0AYSEoP82
 wGWYpBJYFa7KxE4P7v24qmtBMKqXX2lBQy5i9YnNPyGNJ4TOFgCckS+cx
 xttPuABoyPVi/HetWlsoRC9Cc8SxALjMABGVbLs8Dv9F1fitYM8U3Gegp A==;
X-CSE-ConnectionGUID: k5+G6rd1Q8uQBkaqAMs6ug==
X-CSE-MsgGUID: uCCwcKZQQ62pWnFvWWgY3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6021097"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6021097"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:56:21 -0800
X-CSE-ConnectionGUID: R0t90zezTkqU1nO3yu5OKQ==
X-CSE-MsgGUID: psRWMUthSzeFBwYyK3y7Ig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15722049"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by fmviesa004.fm.intel.com with ESMTP; 11 Dec 2026 02:56:20 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: dawid.wesierski@intel.com, manoj.kumar.subbarao@intel.com,
 Paul Greenwalt <paul.greenwalt@intel.com>, vladimir.medvedkin@intel.com
Subject: [PATCH v2 2/6] net/iavf/base: add VF Earliest TxTime First offload
 flag
Date: Fri, 11 Dec 2026 16:26:03 +0530
Message-ID: <20261211105607.553761-3-soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211105607.553761-1-soumyadeep.hore@intel.com>
References: <20261202125739.3662552-2-soumyadeep.hore@intel.com>
 <20261211105607.553761-1-soumyadeep.hore@intel.com>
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

Add the VF capability flag VIRTCHNL_VF_OFFLOAD_TXTIME to negotiate VF ETF
support between the PF and VF driver.

As the flag is beyond bit 31 of the legacy vf_cap_flags field, it is
negotiated through the extended capability message VIRTCHNL_OP_GET_VF_CAPS2
(struct virtchnl_vf_caps2), which is gated by the VIRTCHNL_VF_CAPS2 flag
in vf_cap_flags.

Signed-off-by: Paul Greenwalt <paul.greenwalt@intel.com>
Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 drivers/net/intel/iavf/base/virtchnl.h | 30 ++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/drivers/net/intel/iavf/base/virtchnl.h b/drivers/net/intel/iavf/base/virtchnl.h
index 513e4b5d52..f3f1965f00 100644
--- a/drivers/net/intel/iavf/base/virtchnl.h
+++ b/drivers/net/intel/iavf/base/virtchnl.h
@@ -195,6 +195,7 @@ enum virtchnl_ops {
 	VIRTCHNL_OP_HQOS_ELEMS_DEL = 133,
 	VIRTCHNL_OP_HQOS_ELEMS_MOVE = 134,
 	VIRTCHNL_OP_HQOS_ELEMS_CONF = 135,
+	VIRTCHNL_OP_GET_VF_CAPS2 = 136,
 	VIRTCHNL_OP_MAX,
 };
 
@@ -361,6 +362,8 @@ static inline const char *virtchnl_op_str(enum virtchnl_ops v_opcode)
 		return "VIRTCHNL_OP_HQOS_ELEMS_MOVE";
 	case VIRTCHNL_OP_HQOS_ELEMS_CONF:
 		return "VIRTCHNL_OP_HQOS_ELEMS_CONF";
+	case VIRTCHNL_OP_GET_VF_CAPS2:
+		return "VIRTCHNL_OP_GET_VF_CAPS2";
 	case VIRTCHNL_OP_MAX:
 		return "VIRTCHNL_OP_MAX";
 	default:
@@ -471,6 +474,10 @@ VIRTCHNL_CHECK_STRUCT_LEN(16, virtchnl_vsi_resource);
 #define VIRTCHNL_VF_OFFLOAD_L2			BIT(0)
 #define VIRTCHNL_VF_OFFLOAD_IWARP		BIT(1)
 #define VIRTCHNL_VF_OFFLOAD_RSVD		BIT(2)
+/* If set in vf_cap_flags, the VF and PF support the extended capability
+ * negotiation via VIRTCHNL_OP_GET_VF_CAPS2 (shares bit 2 with RSVD).
+ */
+#define VIRTCHNL_VF_CAPS2			BIT(2)
 #define VIRTCHNL_VF_OFFLOAD_RSS_AQ		BIT(3)
 #define VIRTCHNL_VF_OFFLOAD_RSS_REG		BIT(4)
 #define VIRTCHNL_VF_OFFLOAD_WB_ON_ITR		BIT(5)
@@ -501,6 +508,14 @@ VIRTCHNL_CHECK_STRUCT_LEN(16, virtchnl_vsi_resource);
 #define VIRTCHNL_VF_CAP_DCF			BIT(30)
 #define VIRTCHNL_VF_CAP_PTP			BIT(31)
 
+/* Extended VF capability flags negotiated via VIRTCHNL_OP_GET_VF_CAPS2.
+ * These are bit positions in the extended capability bitmap (which includes
+ * the original 32 bits at the same positions), not bits within the 32-bit
+ * vf_cap_flags field. Flags greater than 31 are only available via caps2.
+ */
+#define VIRTCHNL_VF_OFFLOAD_TXTIME		32
+#define VIRTCHNL_VF_CAPS_MAX			33
+
 #define VF_BASE_MODE_OFFLOADS (VIRTCHNL_VF_OFFLOAD_L2 | \
 			       VIRTCHNL_VF_OFFLOAD_VLAN | \
 			       VIRTCHNL_VF_OFFLOAD_RSS_PF)
@@ -520,6 +535,21 @@ struct virtchnl_vf_resource {
 
 VIRTCHNL_CHECK_STRUCT_LEN(36, virtchnl_vf_resource);
 
+/* VIRTCHNL_OP_GET_VF_CAPS2
+ * Generic extended capability flags. The VF sends this message to negotiate an
+ * extended set of capability flags if VIRTCHNL_VF_CAPS2 is set in
+ * virtchnl_vf_resource::vf_cap_flags. On send, the VF sets what capabilities it
+ * requests; on reply, the PF indicates what has been enabled for the VF. The
+ * bitmap includes the original 32 vf_cap_flags bits at the same positions, plus
+ * flags that do not fit there (e.g. VIRTCHNL_VF_OFFLOAD_TXTIME).
+ */
+struct virtchnl_vf_caps2 {
+	u32 flags_len;
+	u32 vf_cap_flags[];
+};
+
+VIRTCHNL_CHECK_STRUCT_LEN(4, virtchnl_vf_caps2);
+
 /* VIRTCHNL_OP_CONFIG_TX_QUEUE
  * VF sends this message to set up parameters for one TX queue.
  * External data buffer contains one instance of virtchnl_txq_info.
-- 
2.43.0


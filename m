Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31240606A336
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 11:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h/qwbovi
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 65E834275D;
	Fri, 11 Dec 2026 12:58:27 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by mails.dpdk.org (Postfix) with ESMTPS id 130D0402D2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 12:58:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796990305; x=1828526305;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=oMAwXvPBz8TSauUptGCR8OCyqatO1f12fYLcDUCDVK8=;
 b=h/qwbovi2dQzLEr78Z0WIV2aCmo+ZW7QDoRW37BkcwvhURYjdscyjor4
 T2x/c1L0BHBxfSzmhhqJ4waeu6pGQJEzy0j6MVRYa62rxEeZFs0pzbxWy
 n2hjEvrcXTYpbyIDHzhQCLdnAc5KhVSFTJgu5bM5k2UW+ifTn+6TGT9O6
 k0PmVZmrHeBTvltFOAvI8/4vs8MFj/QJ39ahD/iaRmAcA0o6upM4aL5M6
 Yr24Od5lZl3et/XRvPbTbK0kN9q4YQMTeoaJ5moXwlHrkhd1Ji8RN/2wn
 iT2py85cYZNlNHTJGPKu7/qDk1O0RdV5r5F04nWxNET7q7u5MmKVSyNmU g==;
X-CSE-ConnectionGUID: FNVb/48hTbSpkE291JG9Zw==
X-CSE-MsgGUID: BPg/EAI7ToCXLO/55Nb50A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5988639"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5988639"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 03:58:24 -0800
X-CSE-ConnectionGUID: i7l8nid4QECQZya8wBDj0w==
X-CSE-MsgGUID: xDttYITqTZiUoK8TQaXlNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17497168"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by fmviesa012.fm.intel.com with ESMTP; 11 Dec 2026 03:58:21 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: dawid.wesierski@intel.com, manoj.kumar.subbarao@intel.com,
 Paul Greenwalt <paul.greenwalt@intel.com>, vladimir.medvedkin@intel.com
Subject: [PATCH v3 3/6] net/iavf/base: add VF Earliest TxTime First offload
 register
Date: Fri, 11 Dec 2026 17:28:04 +0530
Message-ID: <20261211115807.1047717-4-soumyadeep.hore@intel.com>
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

Add the timestamp ring doorbell register IAVF_GLQTX_TXTIME_DBELL_LSB and
the Tx time stamp descriptor struct iavf_ts_desc.

Signed-off-by: Paul Greenwalt <paul.greenwalt@intel.com>
Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 drivers/net/intel/iavf/base/iavf_register.h | 1 +
 drivers/net/intel/iavf/base/iavf_type.h     | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/drivers/net/intel/iavf/base/iavf_register.h b/drivers/net/intel/iavf/base/iavf_register.h
index 96df411e06..1ca5110c6a 100644
--- a/drivers/net/intel/iavf/base/iavf_register.h
+++ b/drivers/net/intel/iavf/base/iavf_register.h
@@ -83,6 +83,7 @@
 #define IAVF_VFINT_STAT_CTL01                      0x00005400 /* Reset: CORER */
 #define IAVF_QRX_TAIL1(_Q)        (0x00002000 + ((_Q) * 4)) /* _i=0...15 */ /* Reset: CORER */
 #define IAVF_QTX_TAIL1(_Q)        (0x00000000 + ((_Q) * 4)) /* _i=0...15 */ /* Reset: PFR */
+#define IAVF_GLQTX_TXTIME_DBELL_LSB(_Q) (0x0000D000 + ((_Q) * 8)) /* _Q=0...255 */ /* Reset: PFR */
 #define IAVF_VFQF_HENA(_i)             (0x0000C400 + ((_i) * 4)) /* _i=0...1 */ /* Reset: CORER */
 #define IAVF_VFQF_HKEY(_i)         (0x0000CC00 + ((_i) * 4)) /* _i=0...12 */ /* Reset: CORER */
 #define IAVF_VFQF_HKEY_MAX_INDEX   12
diff --git a/drivers/net/intel/iavf/base/iavf_type.h b/drivers/net/intel/iavf/base/iavf_type.h
index b7d7027b9d..1597a49150 100644
--- a/drivers/net/intel/iavf/base/iavf_type.h
+++ b/drivers/net/intel/iavf/base/iavf_type.h
@@ -713,6 +713,11 @@ enum iavf_rx_prog_status_desc_error_bits {
 #define IAVF_FOUR_BIT_MASK	0xF
 #define IAVF_EIGHTEEN_BIT_MASK	0x3FFFF
 
+/* Tx time stamp descriptor */
+struct iavf_ts_desc {
+	__le32 tx_desc_idx_tstamp;
+};
+
 /* TX Descriptor */
 struct iavf_tx_desc {
 	__le64 buffer_addr; /* Address of descriptor's data buf */
-- 
2.43.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BEE606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 06:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dgFRkiRK
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9F69A41060;
	Tue,  8 Dec 2026 07:30:17 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by mails.dpdk.org (Postfix) with ESMTPS id B3BAF402A3;
 Tue,  8 Dec 2026 07:30:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796711416; x=1828247416;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=0fQ4uTrunRkz97vZekZTm+o1N9w+5eLLMSfm7Kn3Evw=;
 b=dgFRkiRKnlPn1zsTx7x+uPjyTWrGcJMCKZEsMVnlaIuj9a4vwVU/R08z
 kWRhZMuziEvpiNm9KglEEsvhRUQ5z1fq+p9vX40qcmR2ZhvpYOxz7/639
 ycNR//x8EQhGY0HXvSGrrGsQP1NO49RYzEmx6wPtvWTleC0zAfW610YRy
 pO59p3vIxq5mqOKuiKmc7Ojxm7m+esGwJGIKG9IH6WSm/09VSjEdSw+kB
 HTlxcWKuwM8uJvRLZJNUm9Y3gY1dh2MBChLH15ioHdMx3znlFQ6yosjJR
 VvEAIuxQ5ZbZiY6dqpPBVyCnp+SaWEbq/AhcsaUs7V7VVmoJFeoncELPw w==;
X-CSE-ConnectionGUID: XrLdvEsnR/uvi7o/710JCQ==
X-CSE-MsgGUID: YMgp5s5qRii37C7OANenUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5524899"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5524899"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 22:30:15 -0800
X-CSE-ConnectionGUID: 9bmzy18CRWWgwoQw01zgFA==
X-CSE-MsgGUID: eBp49RbATAiK0dPAwJ7Pxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16636417"
Received: from npg-npf-wlpr-srv19.iind.intel.com ([10.190.212.201])
 by fmviesa011.fm.intel.com with ESMTP; 07 Dec 2026 22:30:13 -0800
From: Shaiq Wani <shaiq.wani@intel.com>
To: dev@dpdk.org,
	bruce.richardson@intel.com,
	aman.deep.singh@intel.com
Cc: stable@dpdk.org
Subject: [PATCH v2 1/3] net/cpfl: fix VSI lookup on MMG devices
Date: Tue,  8 Dec 2026 12:00:05 +0530
Message-Id: <20261208063007.1388249-2-shaiq.wani@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208063007.1388249-1-shaiq.wani@intel.com>
References: <20261119055253.3457200-1-shaiq.wani@intel.com>
 <20261208063007.1388249-1-shaiq.wani@intel.com>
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CPCHNL2 function type is encoded differently by the MEV and MMG
control planes. MEV uses CPCHNL2_FTYPE_LAN_PF (2) and
CPCHNL2_FTYPE_LAN_VF (0); MMG and vCPF use
VCPF_CPCHNL2_FTYPE_LAN_PF (0) and VCPF_CPCHNL2_FTYPE_LAN_VF (1). The
latter enum is named after the vCPF device it was first added for,
but MMG uses the same encoding.

cpfl_get_vsi_id() hardcodes CPCHNL2_FTYPE_LAN_PF when building the
vport-map hash key for a PF vport. The entries in that map are
created from CPCHNL2_EVENT_VPORT_CREATED events using the func_type
sent by the control plane, so on MMG the key never matches, the
lookup fails and flow validation cannot obtain the VSI needed to
build flow metadata. Before the fixed commit MMG did not reach this
path at all and silently returned VSI 0.

Add a cpfl_func_type_pf() helper that returns the MEV constant for
CPFL_DEV_ID_MEV and the VCPF constant for every other device, and use
it in cpfl_get_vsi_id(). MEV is the only device using the legacy
encoding, so keying on it keeps the helper correct for MMG and vCPF
without a per-device list.

Fixes: 5a329d2844a9 ("net/cpfl: make device checks more generic")
Cc: stable@dpdk.org

Signed-off-by: Shaiq Wani <shaiq.wani@intel.com>
---
v2:
- Move the device check into a cpfl_func_type_pf() helper so patch 2
  can reuse it.
- Key on CPFL_DEV_ID_MEV instead of listing the newer devices.
- Retitle as a fix, add Cc: stable.

 drivers/net/intel/cpfl/cpfl_ethdev.h | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/intel/cpfl/cpfl_ethdev.h b/drivers/net/intel/cpfl/cpfl_ethdev.h
index 49a0979f2c..6148780bbc 100644
--- a/drivers/net/intel/cpfl/cpfl_ethdev.h
+++ b/drivers/net/intel/cpfl/cpfl_ethdev.h
@@ -319,6 +319,14 @@ int vcpf_del_queues(struct cpfl_adapter_ext *adapter);
 #define CPFL_DEV_TO_ITF(dev)				\
 	((struct cpfl_itf *)((dev)->data->dev_private))
 
+/* MEV encodes LAN PF/VF function types as 2/0; MMG and vCPF as 0/1 */
+static inline uint8_t
+cpfl_func_type_pf(const struct cpfl_adapter_ext *adapter)
+{
+	return adapter->base.hw.device_id == CPFL_DEV_ID_MEV ?
+		CPCHNL2_FTYPE_LAN_PF : VCPF_CPCHNL2_FTYPE_LAN_PF;
+}
+
 static inline uint16_t
 cpfl_get_port_id(struct cpfl_itf *itf)
 {
@@ -354,7 +362,7 @@ cpfl_get_vsi_id(struct cpfl_itf *itf)
 		if (!idpf_is_vf_device(&itf->adapter->base.hw)) {
 			vport_id = ((struct cpfl_vport *)itf)->base.vport_id;
 
-			vport_identity.func_type = CPCHNL2_FTYPE_LAN_PF;
+			vport_identity.func_type = cpfl_func_type_pf(itf->adapter);
 			/* host: CPFL_HOST0_CPF_ID, acc: CPFL_ACC_CPF_ID */
 			vport_identity.pf_id = (itf->adapter->host_id == CPFL_HOST_ID_ACC) ?
 							CPFL_ACC_CPF_ID : CPFL_HOST0_CPF_ID;
-- 
2.34.1


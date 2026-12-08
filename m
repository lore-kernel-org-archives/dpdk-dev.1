Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B7AC606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 06:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sb5g1MaA
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3899840EE4;
	Tue,  8 Dec 2026 07:30:21 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by mails.dpdk.org (Postfix) with ESMTPS id BE5D340EE5;
 Tue,  8 Dec 2026 07:30:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796711420; x=1828247420;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=NKbpRBAyLZsxYmZtlu302iT2rVhLoR9ba5ax6OwG60c=;
 b=Sb5g1MaATVXSecRx7Nyo/Mi8rGs+VpuQY0/xauQX8PvysG9J92Ogv0cd
 lY7xmw/oX1JGo0Vlr1VntL8Nbl0J42zTYyhOFbztK/+cuhqEtP6Eq1ZXQ
 7L9QvNmgmdzfns34KmlbIOpmAoBuGy+3/OB7zY3D5KKLf4KIIbIqM+y1z
 vmED6vn5j5gM+A9P5wuTrjCbibea+dSJcBiStbOFeGb6SKgRqB1Sp/cs+
 pEmGyHu8YM3B/pKltzdXGyIugwyVw7+kJWiRam2NIliL7fnumGzcXKwNx
 8W39yY0/tElY3bOeakVBIQKNidOJK/cQUNKSMXVyiI4iz6/IqmGAmV6IH w==;
X-CSE-ConnectionGUID: TYd1XupyRUG96u3z9i0bvA==
X-CSE-MsgGUID: /EJki4dFRoSECNPOdi61og==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5524903"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5524903"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 22:30:18 -0800
X-CSE-ConnectionGUID: IPheLd7cQtitGOsvUd8VYg==
X-CSE-MsgGUID: GJRL19EFRyGOlpEfuyjutA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16636426"
Received: from npg-npf-wlpr-srv19.iind.intel.com ([10.190.212.201])
 by fmviesa011.fm.intel.com with ESMTP; 07 Dec 2026 22:30:16 -0800
From: Shaiq Wani <shaiq.wani@intel.com>
To: dev@dpdk.org,
	bruce.richardson@intel.com,
	aman.deep.singh@intel.com
Cc: stable@dpdk.org
Subject: [PATCH v2 3/3] net/cpfl: fix representor function type on MMG devices
Date: Tue,  8 Dec 2026 12:00:07 +0530
Message-Id: <20261208063007.1388249-4-shaiq.wani@intel.com>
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

The representor code hardcodes the MEV CPCHNL2 function-type
constants, CPCHNL2_FTYPE_LAN_PF (2) and CPCHNL2_FTYPE_LAN_VF (0).
MMG encodes them as 0 and 1, so on MMG devices:

- cpfl_repr_vport_list_query(), cpfl_repr_vport_info_query() and
  cpfl_repr_link_update() send func_type to the control plane in the
  CPCHNL2 vport list/info requests. The MEV value for a PF is not a
  valid MMG function type, so the control plane cannot resolve the
  queried function, representor creation fails and link state cannot
  be polled.
- cpfl_match_repr_with_vport() compares the func_type returned by the
  control plane against the MEV constants, so no vport ever matches a
  representor.
- cpfl_repr_vport_map_update() stores the MEV PF constant in the
  vport-map hash key, which does not match the key built from the
  CPCHNL2 vport events.

Add a cpfl_func_type_vf() helper alongside cpfl_func_type_pf() and use
them at every representor call site that builds or compares a
func_type.

Fixes: 7b9395cb7dfe ("net/cpfl: update CP channel API")
Cc: stable@dpdk.org

Signed-off-by: Shaiq Wani <shaiq.wani@intel.com>
---
v2:
- New patch.

 drivers/net/intel/cpfl/cpfl_ethdev.h      |  7 +++++++
 drivers/net/intel/cpfl/cpfl_representor.c | 25 ++++++++++++-----------
 2 files changed, 20 insertions(+), 12 deletions(-)

diff --git a/drivers/net/intel/cpfl/cpfl_ethdev.h b/drivers/net/intel/cpfl/cpfl_ethdev.h
index 6148780bbc..e84b81fa41 100644
--- a/drivers/net/intel/cpfl/cpfl_ethdev.h
+++ b/drivers/net/intel/cpfl/cpfl_ethdev.h
@@ -327,6 +327,13 @@ cpfl_func_type_pf(const struct cpfl_adapter_ext *adapter)
 		CPCHNL2_FTYPE_LAN_PF : VCPF_CPCHNL2_FTYPE_LAN_PF;
 }
 
+static inline uint8_t
+cpfl_func_type_vf(const struct cpfl_adapter_ext *adapter)
+{
+	return adapter->base.hw.device_id == CPFL_DEV_ID_MEV ?
+		CPCHNL2_FTYPE_LAN_VF : VCPF_CPCHNL2_FTYPE_LAN_VF;
+}
+
 static inline uint16_t
 cpfl_get_port_id(struct cpfl_itf *itf)
 {
diff --git a/drivers/net/intel/cpfl/cpfl_representor.c b/drivers/net/intel/cpfl/cpfl_representor.c
index b56acdbea0..4bb4d9e418 100644
--- a/drivers/net/intel/cpfl/cpfl_representor.c
+++ b/drivers/net/intel/cpfl/cpfl_representor.c
@@ -349,12 +349,12 @@ cpfl_repr_link_update(struct rte_eth_dev *ethdev,
 	if (wait_to_complete) {
 		if (repr->repr_id.type == RTE_ETH_REPRESENTOR_PF) {
 			/* PF */
-			vi.func_type = CPCHNL2_FTYPE_LAN_PF;
+			vi.func_type = cpfl_func_type_pf(adapter);
 			vi.pf_id = cpfl_func_id_get(repr->repr_id.host_id, repr->repr_id.pf_id);
 			vi.vf_id = 0;
 		} else {
 			/* VF */
-			vi.func_type = CPCHNL2_FTYPE_LAN_VF;
+			vi.func_type = cpfl_func_type_vf(adapter);
 			vi.pf_id = CPFL_HOST0_APF;
 			vi.vf_id = repr->repr_id.vf_id;
 		}
@@ -450,20 +450,21 @@ cpfl_repr_init(struct rte_eth_dev *eth_dev, void *init_param)
 }
 
 static bool
-cpfl_match_repr_with_vport(const struct cpfl_repr_id *repr_id,
+cpfl_match_repr_with_vport(const struct cpfl_adapter_ext *adapter,
+			   const struct cpfl_repr_id *repr_id,
 			   struct cpchnl2_vport_info *info)
 {
 	int func_id;
 
 	if (repr_id->type == RTE_ETH_REPRESENTOR_PF &&
-	    info->func_type == CPCHNL2_FTYPE_LAN_PF) {
+	    info->func_type == cpfl_func_type_pf(adapter)) {
 		func_id = cpfl_func_id_get(repr_id->host_id, repr_id->pf_id);
 		if (func_id < 0 || func_id != info->pf_id)
 			return false;
 		else
 			return true;
 	} else if (repr_id->type == RTE_ETH_REPRESENTOR_VF &&
-		   info->func_type == CPCHNL2_FTYPE_LAN_VF) {
+		   info->func_type == cpfl_func_type_vf(adapter)) {
 		if (repr_id->vf_id == info->vf_id)
 			return true;
 	}
@@ -481,12 +482,12 @@ cpfl_repr_vport_list_query(struct cpfl_adapter_ext *adapter,
 
 	if (repr_id->type == RTE_ETH_REPRESENTOR_PF) {
 		/* PF */
-		vi.func_type = CPCHNL2_FTYPE_LAN_PF;
+		vi.func_type = cpfl_func_type_pf(adapter);
 		vi.pf_id = cpfl_func_id_get(repr_id->host_id, repr_id->pf_id);
 		vi.vf_id = 0;
 	} else {
 		/* VF */
-		vi.func_type = CPCHNL2_FTYPE_LAN_VF;
+		vi.func_type = cpfl_func_type_vf(adapter);
 		vi.pf_id = CPFL_HOST0_APF;
 		vi.vf_id = repr_id->vf_id;
 	}
@@ -507,12 +508,12 @@ cpfl_repr_vport_info_query(struct cpfl_adapter_ext *adapter,
 
 	if (repr_id->type == RTE_ETH_REPRESENTOR_PF) {
 		/* PF */
-		vi.func_type = CPCHNL2_FTYPE_LAN_PF;
+		vi.func_type = cpfl_func_type_pf(adapter);
 		vi.pf_id = cpfl_func_id_get(repr_id->host_id, repr_id->pf_id);
 		vi.vf_id = 0;
 	} else {
 		/* VF */
-		vi.func_type = CPCHNL2_FTYPE_LAN_VF;
+		vi.func_type = cpfl_func_type_vf(adapter);
 		vi.pf_id = CPFL_HOST0_APF;
 		vi.vf_id = repr_id->vf_id;
 	}
@@ -533,12 +534,12 @@ cpfl_repr_vport_map_update(struct cpfl_adapter_ext *adapter,
 	vi.vport_id = vport_id;
 	if (repr_id->type == RTE_ETH_REPRESENTOR_PF) {
 		/* PF */
-		vi.func_type = CPCHNL2_FTYPE_LAN_PF;
+		vi.func_type = cpfl_func_type_pf(adapter);
 		vi.pf_id = cpfl_func_id_get(repr_id->host_id, repr_id->pf_id);
 		vi.vf_id = 0;
 	} else {
 		/* VF */
-		vi.func_type = CPCHNL2_FTYPE_LAN_VF;
+		vi.func_type = cpfl_func_type_vf(adapter);
 		vi.pf_id = CPFL_HOST0_APF;
 		vi.vf_id = repr_id->vf_id;
 	}
@@ -633,7 +634,7 @@ cpfl_repr_create(struct rte_pci_device *pci_dev, struct cpfl_adapter_ext *adapte
 					(const void **)&vp_id, (void **)&vi, &iter_iter) >= 0) {
 			struct cpfl_repr_param param;
 
-			if (!cpfl_match_repr_with_vport(repr_id, &vi->vport.info))
+			if (!cpfl_match_repr_with_vport(adapter, repr_id, &vi->vport.info))
 				continue;
 
 			param.adapter = adapter;
-- 
2.34.1


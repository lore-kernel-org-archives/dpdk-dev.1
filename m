Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12943606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 06:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QGBwSutE
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 80553410E7;
	Tue,  8 Dec 2026 07:30:18 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by mails.dpdk.org (Postfix) with ESMTPS id CF6AF40ED4;
 Tue,  8 Dec 2026 07:30:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796711417; x=1828247417;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=/mESXNLf7SaSNxFArIzIrOFP1+kma7WI2ZNSBIq/lzY=;
 b=QGBwSutEnCGsAbLFUuvbx2ZNQ4xGG6DFSibm12lzryJvIlDYEquGlTeN
 e5q58kDvFTU8gXaJOsV8e356qVKc5YTVjcNUZTdJ3ZN7dPoJ6odPO1Ss4
 yVuI6+Vj95ptznWR57hWoI8GWy1AIyUgfvNhtxNWYGYXMGobH9dTf2xDj
 Fzo5gUNp11GrmlNea/0IciP+K8X2VU7OcHRtRfWAlBKwhwOs6DWksPxj9
 ctwIrI8356HXXIQuRn4NPc9QaZj/WWXT4slbCL1jQJTYMvnfD2tHAsOWC
 K18VtuiAJf+HupGp1GvdCmGon/AjhTlD3RQP7QHI7gMgt7hwzu1XOspP8 g==;
X-CSE-ConnectionGUID: SVr35HJPQDiU2FtZgSTOQw==
X-CSE-MsgGUID: 3btIRbOWSFqWuwNQseXItg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5524902"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5524902"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 22:30:16 -0800
X-CSE-ConnectionGUID: lRHDXvPLRoGZq7Via5mbKg==
X-CSE-MsgGUID: t/UgeTkQR7iFNlMtWBqs0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16636421"
Received: from npg-npf-wlpr-srv19.iind.intel.com ([10.190.212.201])
 by fmviesa011.fm.intel.com with ESMTP; 07 Dec 2026 22:30:15 -0800
From: Shaiq Wani <shaiq.wani@intel.com>
To: dev@dpdk.org,
	bruce.richardson@intel.com,
	aman.deep.singh@intel.com
Cc: stable@dpdk.org
Subject: [PATCH v2 2/3] net/cpfl: fix PF representor vport map key
Date: Tue,  8 Dec 2026 12:00:06 +0530
Message-Id: <20261208063007.1388249-3-shaiq.wani@intel.com>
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

cpfl_repr_vport_map_update() builds the vport-map hash key for a PF
representor with the VF function type and never initializes vf_id.
The key therefore does not match the one built from
CPCHNL2_EVENT_VPORT_CREATED for the same vport: a later event adds a
duplicate entry, and CPCHNL2_EVENT_VPORT_DESTROYED cannot find and
remove the entry.

Use the PF function type and clear vf_id so the key is fully
initialized and matches the event path.

Fixes: 7b9395cb7dfe ("net/cpfl: update CP channel API")
Fixes: 72617df0b3f2 ("net/cpfl: create port representor")
Cc: stable@dpdk.org

Signed-off-by: Shaiq Wani <shaiq.wani@intel.com>
---
v2:
- New patch.

 drivers/net/intel/cpfl/cpfl_representor.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/intel/cpfl/cpfl_representor.c b/drivers/net/intel/cpfl/cpfl_representor.c
index bb28c0b989..b56acdbea0 100644
--- a/drivers/net/intel/cpfl/cpfl_representor.c
+++ b/drivers/net/intel/cpfl/cpfl_representor.c
@@ -533,8 +533,9 @@ cpfl_repr_vport_map_update(struct cpfl_adapter_ext *adapter,
 	vi.vport_id = vport_id;
 	if (repr_id->type == RTE_ETH_REPRESENTOR_PF) {
 		/* PF */
-		vi.func_type = CPCHNL2_FTYPE_LAN_VF;
+		vi.func_type = CPCHNL2_FTYPE_LAN_PF;
 		vi.pf_id = cpfl_func_id_get(repr_id->host_id, repr_id->pf_id);
+		vi.vf_id = 0;
 	} else {
 		/* VF */
 		vi.func_type = CPCHNL2_FTYPE_LAN_VF;
-- 
2.34.1


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CAE606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NKLlN4L9
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D9D2D41148;
	Tue,  8 Dec 2026 09:07:55 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by mails.dpdk.org (Postfix) with ESMTPS id 6825540EE1;
 Tue,  8 Dec 2026 09:07:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796717274; x=1828253274;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=G7njOyCZKxG/TMEm0rALmoQiY5T1ycdIH5Ce+yCdwXQ=;
 b=NKLlN4L9RcyYfcOSQB2YF4jSK6fUFjhBJcza6CnVfVoBJ+tLsDdGOSWf
 xzrCfXe19Bk4d/Q4kxK8dq6ixTAah2hIv10HLV3TuOrpaKRgCsra9mtj6
 jpDwzytYld7MOmyr8Sq4u+6geTKnKIN36jsojItJOQYo6dNaegzFR1cR6
 45PMS8q0pc9jPQQPwriEeVn7C3i0fqvz2NPToaQp6n6Kk6qPdA6noxUI3
 RdLhPS5ELW/DWS1U1MvvLAeONlRoWssaCLE6bTIzE7dGkLI6vkZcsrj3V
 wrdeG2hMzew2/r/xV/DxWtvuyYKOR01mUV9/BiwgNYegDjR7ItvpbQEKp Q==;
X-CSE-ConnectionGUID: 4GWPtoITTNGLrYICnwXRlA==
X-CSE-MsgGUID: pzh+4MK5Q9GahWR+nhI2qQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5553579"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5553579"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:07:40 -0800
X-CSE-ConnectionGUID: S7Zrgvx4RvCSfYvq8sN7HA==
X-CSE-MsgGUID: +E4qe3HHSYiA8O3Xk+rk+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14778816"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 00:07:37 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, anatoly.burakov@intel.com,
 jingjing.wu@intel.com, praveen.shetty@intel.com, aman.deep.singh@intel.com,
 Anurag Mandal <anurag.mandal@intel.com>, stable@dpdk.org
Subject: [PATCH 08/12] net/cpfl: fix uninitialized return in representor
 creation
Date: Tue,  8 Dec 2026 08:01:43 +0000
Message-Id: <5bad688889d9983d80676d0fbbdd76750d11cf97.1796712350.git.anurag.mandal@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1796712350.git.anurag.mandal@intel.com>
References: <cover.1796712350.git.anurag.mandal@intel.com>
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

cpfl_repr_create() sets its return value only inside the
loop over the representor allowlist.
If the allowlist is empty, as when no representor devarg
is given, or if all its representors already exist, the
function returns an uninitialized value, which can fail
the probe.

Initialize the return value to 0.

Bugzilla ID: 2114
Fixes: 72617df0b3f2 ("net/cpfl: create port representor")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/cpfl/cpfl_representor.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/intel/cpfl/cpfl_representor.c b/drivers/net/intel/cpfl/cpfl_representor.c
index bb28c0b989..e9edc7094f 100644
--- a/drivers/net/intel/cpfl/cpfl_representor.c
+++ b/drivers/net/intel/cpfl/cpfl_representor.c
@@ -560,7 +560,7 @@ cpfl_repr_create(struct rte_pci_device *pci_dev, struct cpfl_adapter_ext *adapte
 	const struct cpfl_vport_id *vp_id;
 	struct cpchnl2_get_vport_list_response *vlist_resp;
 	struct cpchnl2_get_vport_info_response vinfo_resp;
-	int ret;
+	int ret = 0;
 
 	vlist_resp = rte_zmalloc(NULL, IDPF_DFLT_MBX_BUF_SIZE, 0);
 	if (vlist_resp == NULL)
-- 
2.25.1


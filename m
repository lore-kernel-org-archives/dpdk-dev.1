Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA75F606A339
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eWbULOp0
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B97224278C;
	Tue,  8 Dec 2026 09:07:57 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by mails.dpdk.org (Postfix) with ESMTPS id 473F3410E6;
 Tue,  8 Dec 2026 09:07:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796717275; x=1828253275;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=p1rIBqIBtR8Fqt7YSMeR4nY9ijRYRTznoQoNQDKb8oY=;
 b=eWbULOp0QtLyBC6L5hNsDVpddYFm1OkksRD+WgztBqXOBO6PlstwPZwS
 KRW1ELgHdMZNxaqskyUg/aY8MfGghi6bK8bb/pjMlin8Czi38IFkX2jcp
 YByltj6ZMXziYfQ3uplccUCss6sCnY5iYWPhQ1nEmDwyACr5HVW2PRxKv
 pBurHutTVL+KE4u4Dfgm08znwaukQ9WqnErQrVdaaar8yP7d4NYBTOxCY
 J7s5rwSJUZCgBkqWlKasrtjmZUtMrFwr6itrJn2qEldmb+Qih70Xznt+o
 Tu88792njMHFM/uD9rzGAGHcmcMFiD+uLkGemNJHXwbxLOHnOO8l83vg5 w==;
X-CSE-ConnectionGUID: WTsLa2YHRDuHe68k8Wzoew==
X-CSE-MsgGUID: 1NaOT70oSy66u2e+O0R/Kw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5553580"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5553580"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:07:42 -0800
X-CSE-ConnectionGUID: bAZnFRQaSjWQGtf14miIYg==
X-CSE-MsgGUID: rhNzyPR/R9i2bgjsZxZb0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14778822"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 00:07:39 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, anatoly.burakov@intel.com,
 jingjing.wu@intel.com, praveen.shetty@intel.com, aman.deep.singh@intel.com,
 Anurag Mandal <anurag.mandal@intel.com>, stable@dpdk.org
Subject: [PATCH 09/12] net/idpf: fix adapter leak on probe failure
Date: Tue,  8 Dec 2026 08:01:44 +0000
Message-Id: <4248348fe8e48931d9cd242a342425ad150f02be.1796712350.git.anurag.mandal@intel.com>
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

idpf_pci_probe() does not free the adapter
structure when initializing the adapter
fails on the first probe of a device.

Free it on this error path.
idpf_adapter_ext_init() already releases
everything else it set up when it fails.

Bugzilla ID: 2114
Fixes: 549343c25db8 ("net/idpf: support device initialization")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/idpf/idpf_ethdev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/intel/idpf/idpf_ethdev.c b/drivers/net/intel/idpf/idpf_ethdev.c
index 6a874bfa08..c2f7aa9492 100644
--- a/drivers/net/intel/idpf/idpf_ethdev.c
+++ b/drivers/net/intel/idpf/idpf_ethdev.c
@@ -1673,6 +1673,7 @@ idpf_pci_probe(struct rte_pci_driver *pci_drv __rte_unused,
 		retval = idpf_adapter_ext_init(pci_dev, adapter);
 		if (retval != 0) {
 			PMD_INIT_LOG(ERR, "Failed to init adapter.");
+			rte_free(adapter);
 			return retval;
 		}
 
-- 
2.25.1


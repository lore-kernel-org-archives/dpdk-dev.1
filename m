Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3162F606A325
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=edCa+Qd/
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 78A2540A67;
	Tue,  1 Dec 2026 12:01:33 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by mails.dpdk.org (Postfix) with ESMTPS id 28D9F4068E;
 Tue,  1 Dec 2026 12:01:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796122891; x=1827658891;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=UxlCj3IsAN3SN/VxpzPIa5xCa0pi6JRSRoU9ASJU2F4=;
 b=edCa+Qd/BPIWL+sK2WqHbDpC7IlqgHCXYd7jiOeueE44KJbXXsEHRvtv
 U33S3D7EsqLskSXMBTKrKxQr/Rsu7OOJl9wpPPWHzhuyBX0nCOmpDnxLH
 iWylwochkK6DzdKYcaiMkqwni4VzSdovw/ehUXpCaju2tG3fabjozKSrr
 wCRbb9/k+xQMQ/hq7ErW2cubb5f1/5t4t1g+iScGmnwGx7PVI7BbU8ICn
 k5SzT3L1muC6c1Mcq0huxeGjMfQ+GUiPbZWFVhBRpe2JrnZwUtFgNAN1L
 uLdPz/JKk1zv0Zj1UxViuT0OeorPKhij3Qo6cmQCZG6XaFFAwGfcNkpuI Q==;
X-CSE-ConnectionGUID: 0oLgkJSbTz2UvLHt0getrQ==
X-CSE-MsgGUID: dpPKM8LUSxC8kcFTrqHMsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4839280"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4839280"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:01:31 -0800
X-CSE-ConnectionGUID: ZrOiLo18TzaAx4ZFDA0/pw==
X-CSE-MsgGUID: yXxQPXgzTHeSAqy9ctWBUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13055251"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa004.jf.intel.com with ESMTP; 01 Dec 2026 03:01:29 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH v2 7/9] net/ixgbe: fix eventfd leak on start failure
Date: Tue,  1 Dec 2026 10:55:18 +0000
Message-Id: <791cbb7c3a725394733806ea8e9e2f8f7481e6ad.1796122038.git.anurag.mandal@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1796122038.git.anurag.mandal@intel.com>
References: <cover.1796122038.git.anurag.mandal@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When Rx queue interrupts are enabled, the PF
and VF start functions create eventfds with
rte_intr_efd_enable().
If start fails afterwards, the eventfds are not
released: the ethdev layer does not call dev_stop
after a failed start, and the next start creates
new eventfds over the old ones.
For the VF, close does not release them either,
because ixgbevf_dev_stop() returns early once
the adapter is stopped.

Disable the eventfds on the start error paths,
and free the PF interrupt vector list there as
well, as dev_stop does.

Fixes: 0eb609239efd ("ixgbe: enable Rx queue interrupts for PF and VF")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
---
 drivers/net/intel/ixgbe/ixgbe_ethdev.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/intel/ixgbe/ixgbe_ethdev.c b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
index 6df98f2d09..4181bbcd17 100644
--- a/drivers/net/intel/ixgbe/ixgbe_ethdev.c
+++ b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
@@ -2583,6 +2583,7 @@ ixgbe_dev_start(struct rte_eth_dev *dev)
 						   dev->data->nb_rx_queues)) {
 			PMD_INIT_LOG(ERR, "Failed to allocate %d rx_queues"
 				     " intr_vec", dev->data->nb_rx_queues);
+			rte_intr_efd_disable(intr_handle);
 			return -ENOMEM;
 		}
 	}
@@ -2803,6 +2804,8 @@ ixgbe_dev_start(struct rte_eth_dev *dev)
 error:
 	PMD_INIT_LOG(ERR, "failure in ixgbe_dev_start(): %d", err);
 	ixgbe_dev_clear_queues(dev);
+	rte_intr_efd_disable(intr_handle);
+	rte_intr_vec_list_free(intr_handle);
 	return -EIO;
 }
 
@@ -5539,6 +5542,7 @@ ixgbevf_dev_start(struct rte_eth_dev *dev)
 			PMD_INIT_LOG(ERR, "Failed to allocate %d rx_queues"
 				     " intr_vec", dev->data->nb_rx_queues);
 			ixgbe_dev_clear_queues(dev);
+			rte_intr_efd_disable(intr_handle);
 			return -ENOMEM;
 		}
 	}
-- 
2.25.1


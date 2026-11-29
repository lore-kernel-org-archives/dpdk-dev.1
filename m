Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FACE606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 13:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FGZUnbR/
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B50C040A70;
	Sun, 29 Nov 2026 14:58:54 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by mails.dpdk.org (Postfix) with ESMTPS id 66AB840A6B;
 Sun, 29 Nov 2026 14:58:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795960733; x=1827496733;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=s6BjCYSqIBAKNNmHR82Gpc5aQh/XbKN8jUmP11jjnG4=;
 b=FGZUnbR/C6K813ctNj0IfZ70QDcdxReBZlv0o4/rA8XZTanj08NM7kYW
 NjEiV/NCz4TjExoTfvKg4CAnt9SmP6+yScUWa2B6Po9EWv/rAZ0XAHvsd
 zFeIzFxXdjBV/eBWapXEXBe8qHGmIrqYUkMCGmlNDc22b0IgW2PdLQ2RN
 Eapa364U6/+hEl4GJahIgxt/MXnvhaVfqmiCIKUuJ9ukB6iaCTj7HZx04
 rA6ZVfzyh+Farg7/ZHbShyKsC5bF0xcvjU21K+zIzmhNalFakdAIcE9oC
 cvt/s6ve5v97kZdqn56oxOsay2k6kUe5GZIeTDVn1qPbi3v3kXYXKJWpd g==;
X-CSE-ConnectionGUID: WRORAOQkRYyGbdThqQez+A==
X-CSE-MsgGUID: Eg4f5WCpTLGSsg9cLHDHgw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4707294"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4707294"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 05:58:53 -0800
X-CSE-ConnectionGUID: a0Ei/oPwQwuFFNB5UKfTFw==
X-CSE-MsgGUID: VMT7h8OJSr6bPWbs0T0GJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; d="scan'208";a="12775299"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa006.jf.intel.com with ESMTP; 29 Nov 2026 05:58:51 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH 7/8] net/ixgbe: fix eventfd leak on start failure
Date: Sun, 29 Nov 2026 13:53:12 +0000
Message-Id: <e56d82011d0c78f5f81eab712859e4834dbff899.1795959867.git.anurag.mandal@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1795959867.git.anurag.mandal@intel.com>
References: <cover.1795959867.git.anurag.mandal@intel.com>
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
---
 drivers/net/intel/ixgbe/ixgbe_ethdev.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/intel/ixgbe/ixgbe_ethdev.c b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
index 65314ee80c..798a14bedd 100644
--- a/drivers/net/intel/ixgbe/ixgbe_ethdev.c
+++ b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
@@ -2576,6 +2576,7 @@ ixgbe_dev_start(struct rte_eth_dev *dev)
 						   dev->data->nb_rx_queues)) {
 			PMD_INIT_LOG(ERR, "Failed to allocate %d rx_queues"
 				     " intr_vec", dev->data->nb_rx_queues);
+			rte_intr_efd_disable(intr_handle);
 			return -ENOMEM;
 		}
 	}
@@ -2796,6 +2797,8 @@ ixgbe_dev_start(struct rte_eth_dev *dev)
 error:
 	PMD_INIT_LOG(ERR, "failure in ixgbe_dev_start(): %d", err);
 	ixgbe_dev_clear_queues(dev);
+	rte_intr_efd_disable(intr_handle);
+	rte_intr_vec_list_free(intr_handle);
 	return -EIO;
 }
 
@@ -5532,6 +5535,7 @@ ixgbevf_dev_start(struct rte_eth_dev *dev)
 			PMD_INIT_LOG(ERR, "Failed to allocate %d rx_queues"
 				     " intr_vec", dev->data->nb_rx_queues);
 			ixgbe_dev_clear_queues(dev);
+			rte_intr_efd_disable(intr_handle);
 			return -ENOMEM;
 		}
 	}
-- 
2.25.1


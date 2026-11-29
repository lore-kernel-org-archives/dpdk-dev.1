Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC0B606A323
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 13:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O+5iEFFs
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0B3C240678;
	Sun, 29 Nov 2026 14:58:43 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by mails.dpdk.org (Postfix) with ESMTPS id 94C9940285;
 Sun, 29 Nov 2026 14:58:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795960723; x=1827496723;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=3bhOf2amyVDeBJjRmNlD+bldce6E2Mmyr0CnnW4M/Go=;
 b=O+5iEFFsyAdaV+UfRBYF04qQQdqs0VkQ1T3hYFoUWeqqbbWptxqPEyy2
 wsXBeusIIxo7LdqE2yLrMDm4p7XDqayM0XHHdi8cyV1Azc2Gi4gu2jJPR
 CG6lUDL7mC5QavZgITjO2QyGHH+qvltbr8uSOkttAXqXBzcOcjgdWbwoA
 CRhKGAd/lkgt7b5hnueUlW6nnwBHab7lZpIyQLopiGsIJBCLY0Ss17ccL
 IHRqoFLLzedCqxG9O4j0K6TXnq9XvC3IEtGrP04YSx+EmVG15QrGR+k/+
 RlCCozfZb1hJQ4vxM+YkTtDZXyE/98HCTSNhJKEchBNiKgwToBAGE2AjF A==;
X-CSE-ConnectionGUID: 7UjyOelOQ/+EpTgJRrm9Kg==
X-CSE-MsgGUID: o1Ycuf69Ry2mkJkkGzQyCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4707278"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4707278"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 05:58:42 -0800
X-CSE-ConnectionGUID: 6yVmRsSUTDOxW/xe0YoWyQ==
X-CSE-MsgGUID: bLizUVaWTIOHtjgJ+vJRGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; d="scan'208";a="12775281"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa006.jf.intel.com with ESMTP; 29 Nov 2026 05:58:40 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH 3/8] net/ixgbe: fix Rx mbuf leak on queue start failure
Date: Sun, 29 Nov 2026 13:53:08 +0000
Message-Id: <2f00296e0855afda6acab216a576210ff2ebd8ea.1795959867.git.anurag.mandal@intel.com>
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

ixgbe_alloc_rx_queue_mbufs() returns on the first
allocation failure and leaves the mbufs already
allocated in the software ring.

When called from ixgbe_dev_rx_queue_start(),
nothing releases them and the queue stays in
stopped state, so the ethdev layer does not
call the queue stop callback either.
The next start attempt overwrites the ring
entries and leaks those mbufs.

Free the partially allocated mbufs before
returning the error.

Fixes: 029fd06d40fa ("ixgbe: queue start and stop")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 drivers/net/intel/ixgbe/ixgbe_rxtx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/intel/ixgbe/ixgbe_rxtx.c b/drivers/net/intel/ixgbe/ixgbe_rxtx.c
index 32db2410b0..c9fe970cf6 100644
--- a/drivers/net/intel/ixgbe/ixgbe_rxtx.c
+++ b/drivers/net/intel/ixgbe/ixgbe_rxtx.c
@@ -4653,6 +4653,10 @@ ixgbe_alloc_rx_queue_mbufs(struct ci_rx_queue *rxq)
 		if (mbuf == NULL) {
 			PMD_INIT_LOG(ERR, "RX mbuf alloc failed queue_id=%u",
 				     (unsigned) rxq->queue_id);
+			while (i-- > 0) {
+				rte_mbuf_raw_free(rxe[i].mbuf);
+				rxe[i].mbuf = NULL;
+			}
 			return -ENOMEM;
 		}
 
-- 
2.25.1


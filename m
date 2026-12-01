Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DEB5606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gW1elr0Q
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 15B794065A;
	Tue,  1 Dec 2026 12:01:26 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by mails.dpdk.org (Postfix) with ESMTPS id 985844064E;
 Tue,  1 Dec 2026 12:01:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796122884; x=1827658884;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ddmJOWhomXfGM+Ok5EDTK6zgfazyuKjjnc9mI+fYYrc=;
 b=gW1elr0QFgHNgj/mxjLMEIFA34H473+LMqvY0IKFAwL+jbU0z6NyJTls
 VOUzYiDhGBS31j1jvlk1+04eX3ACusTcKrrtlVbKNYGH6lbxaUyktWfkk
 yDYgG/x+XE/rT5oR75QaCP8RbbfgNcX7AXYxXbbyFiWGG1qe/uHfTapMO
 W2nA3iKB9rw90/qVFm14fhT1ppy31EqHwHnE7FWtGrHX4Luyi9J88MEHd
 wymvQIiSf8jsm/WOgTPAKJRhH0orl/4j0VyDmyNj4k4HZXSGCXCCm7zzp
 eQDOhHbScXkXO+PFlE21TKn/16x+zQYtJ0WCemlo1ALPmBdVtjaTQ6Xo7 g==;
X-CSE-ConnectionGUID: FziYlhQXQfWkZ+1yXDqR8A==
X-CSE-MsgGUID: TafReYbtRVeoaTnV3bY8UQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4839264"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4839264"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:01:23 -0800
X-CSE-ConnectionGUID: rPptUEZ4QgGLMhS/2bb++g==
X-CSE-MsgGUID: b1KdhrAKSJ6yJCGrtKTZAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13055237"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa004.jf.intel.com with ESMTP; 01 Dec 2026 03:01:22 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH v2 3/9] net/ixgbe: fix Rx mbuf leak on queue start failure
Date: Tue,  1 Dec 2026 10:55:14 +0000
Message-Id: <907944dda76a76448cbc1db3088fef921b37cfbe.1796122038.git.anurag.mandal@intel.com>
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
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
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


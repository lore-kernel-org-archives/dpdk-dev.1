Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551E8606A329
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nSwqv286
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5180640656;
	Tue,  1 Dec 2026 12:01:24 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by mails.dpdk.org (Postfix) with ESMTPS id D443E40608;
 Tue,  1 Dec 2026 12:01:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796122882; x=1827658882;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=XNP+v/MgHxsfU9+gmA9Kazv13yt6GY6RQxBdBUhVsM4=;
 b=nSwqv286i9tWgLNl3DEw7LTx3ZQy5EKMD2Kv207ggw6YZcGMPXQ2/i43
 E2osTpjLqPfY73cg8mYS1MzZghKk2VuBdhQ4nd+0XQCaRo/yTD3s1U8bb
 o1+ZcPUiJ/mUO+OU/kvo1w9+Dyo629EsYdK1Tfgr1fsMyfZwoCjyBihJm
 uJdLQFVy+nbQvwMwAuzHVbDJ4O7bNtcoYlJ/fCze6mdIerG7k6Z8986MV
 wCgEDfumKXAl0Mrp0OB8dMcxYrl8gkiZ1bO1nsG/OpshE9Q5u7K7+DqPu
 xBRyAv/TZmYMBDrW1h9xT7DaBApl50d3pCOV7oWbvtYt2FqiPfcmbi8+b A==;
X-CSE-ConnectionGUID: qI6Mr3DgRy6OtgPqXkbR0w==
X-CSE-MsgGUID: uLs4J0QKQimEMTt0AYzcxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4839262"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4839262"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:01:21 -0800
X-CSE-ConnectionGUID: wObAHY3XRKavW8ZZjmiJNQ==
X-CSE-MsgGUID: TXtoIQH1RNqKEbsluZhY1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13055232"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by orviesa004.jf.intel.com with ESMTP; 01 Dec 2026 03:01:20 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH v2 2/9] net/ixgbe: fix Tx queue leak on ring allocation failure
Date: Tue,  1 Dec 2026 10:55:13 +0000
Message-Id: <32931b8fb799f5d03dabcf785df0ddfb7cc06e5e.1796122038.git.anurag.mandal@intel.com>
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

When the descriptor ring memzone cannot be reserved in
ixgbe_dev_tx_queue_setup(), the queue is released with
ixgbe_tx_queue_release().
That function does nothing while txq->ops is NULL, and
ops is only set after the memzone reservation, so the
queue structure is leaked.

Free the queue structure directly on that error path.

Fixes: 429c6d86b371 ("ixgbe: prepare for vector pmd")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
---
 drivers/net/intel/ixgbe/ixgbe_rxtx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/intel/ixgbe/ixgbe_rxtx.c b/drivers/net/intel/ixgbe/ixgbe_rxtx.c
index 49295b5dc8..32db2410b0 100644
--- a/drivers/net/intel/ixgbe/ixgbe_rxtx.c
+++ b/drivers/net/intel/ixgbe/ixgbe_rxtx.c
@@ -2855,7 +2855,7 @@ ixgbe_dev_tx_queue_setup(struct rte_eth_dev *dev,
 			sizeof(union ixgbe_adv_tx_desc) * IXGBE_MAX_RING_DESC,
 			IXGBE_ALIGN, socket_id);
 	if (tz == NULL) {
-		ixgbe_tx_queue_release(txq);
+		rte_free(txq);
 		return -ENOMEM;
 	}
 
-- 
2.25.1


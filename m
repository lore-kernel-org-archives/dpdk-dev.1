Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14225606A33B
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 10:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j+EX/M+X
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E9F1C40078;
	Mon, 14 Dec 2026 11:57:19 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by mails.dpdk.org (Postfix) with ESMTPS id EF63340034;
 Mon, 14 Dec 2026 11:57:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797245838; x=1828781838;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=lMH24+Fj/TttrbbvRTTsojFg/V8fS+IT3pB+GsuYzrE=;
 b=j+EX/M+X9tvL1OrvywFfJTACvd+EjMBCyPwphhmHSBMLHH59nrgZWWoe
 DeGb9etqF29mPEResBCzw8bbcaBiMzfeefOZrwIQ1eo17dTJj/zKXSjhC
 46h3moAuIsILC80bl7B4oOHo1KOgO2WJWG5xnI7K6HPFGZYg9YD68mkR9
 tKimBwCqNtCRJqPlpf3PSuALDKYO6w5ZvMegnQHa4x1TYV1ts4fV5t9BZ
 hN021mEJiRHPVo0MYD2vsCbbHkgE+0EcrOzGqbdeWhfgzSkZBCqWwD9IF
 8ICssYOt/W6NXZ/iilB1GxgJC35FLg0VIPyNZdrcoSGZvukt2E96/giWi Q==;
X-CSE-ConnectionGUID: 9nwtCqwJQqWpBO/GFnnCsw==
X-CSE-MsgGUID: 6LLIpT2lQh+KkdwrOqmXYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6284180"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6284180"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:57:17 -0800
X-CSE-ConnectionGUID: SVxBQVHERHqDCVaGOY8f4g==
X-CSE-MsgGUID: D5mdI+GDRAO9XlL9zt/1fg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16814302"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by fmviesa009.fm.intel.com with ESMTP; 14 Dec 2026 02:57:16 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>,
 stable@dpdk.org
Subject: [PATCH v3 1/3] ethdev: fix event dispatch after port release
Date: Mon, 14 Dec 2026 10:51:34 +0000
Message-Id: <6226e479216df37e938a469fc1569da0999d6c26.1797245083.git.anurag.mandal@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1797245083.git.anurag.mandal@intel.com>
References: <cover.1797245083.git.anurag.mandal@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An application may close or detach a port from
one of its event callbacks, for example on
RTE_ETH_EVENT_INTR_RESET.
The port is then released, which clears its data
and sets the data pointer to NULL, but
rte_eth_dev_callback_process() goes on to the next
matching callback and reads the port ID through
that pointer.

Stop calling callbacks once the port data pointer
has been cleared.
The port state cannot be used for this, as it is
also RTE_ETH_DEV_UNUSED while the port is probed,
when RTE_ETH_EVENT_NEW is reported.

Fixes: 36c46e738120 ("ethdev: cleanup shared data with the last port")
Cc: stable@dpdk.org

Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
---
 lib/ethdev/ethdev_driver.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/ethdev/ethdev_driver.c b/lib/ethdev/ethdev_driver.c
index e6f8d6fe85..0a787f9d46 100644
--- a/lib/ethdev/ethdev_driver.c
+++ b/lib/ethdev/ethdev_driver.c
@@ -222,6 +222,9 @@ rte_eth_dev_callback_process(struct rte_eth_dev *dev,
 				dev_cb.cb_arg, dev_cb.ret_param);
 		rte_spinlock_lock(&eth_dev_cb_lock);
 		cb_lst->active = 0;
+		/* the callback may have released the port */
+		if (dev->data == NULL)
+			break;
 	}
 	rte_spinlock_unlock(&eth_dev_cb_lock);
 	return rc;
-- 
2.25.1


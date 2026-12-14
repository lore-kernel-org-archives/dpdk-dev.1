Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC0B606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 10:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JXUY5hEw
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 25AE440050;
	Mon, 14 Dec 2026 11:57:19 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by mails.dpdk.org (Postfix) with ESMTPS id 152CC40034
 for <dev@dpdk.org>; Mon, 14 Dec 2026 11:57:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797245837; x=1828781837;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=yjzKLXA+ugLoxj1HMFNd8COgjHyugqLvETXoqGP/QHU=;
 b=JXUY5hEwklN0BOkuFutVWK0IZziLWsqJ3OsQpoXgmkwp0N+btRZVuhhM
 ldcxmL58miMJSXfaRpFZjOW0JJXq0TgFLiESSw1Rj9OT5TO33r6ft3Of/
 30Avz9d7K4f87dbwa0fQIArR5VEEJ922hiOOR1/acsOLvXlywV5tAoGhQ
 8rbA27E/pmp7q98zlcGnGCIDM7/4G90ay857FAoEm8ull/IduJ3rLGFTC
 5VDQTFvO7x5Bden2Gmue/xkqtsvdbVKU//ZKhNsJ3mA+e71qB6C72gbqO
 yt4/OOL1dsZHQaseonhFGhdXOXxeQ6Bo+7KgrEgMIDT2/R4NusWUNQaqn w==;
X-CSE-ConnectionGUID: aSs9ZQ/ATD2w0EijGDVHdQ==
X-CSE-MsgGUID: S5NX1jf2SAqwHY+9TxJIow==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6284162"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6284162"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:57:16 -0800
X-CSE-ConnectionGUID: jOsnPL3oQSWLsp5qN8Vfng==
X-CSE-MsgGUID: eGKOKTVgQ8KZC6u58hlNTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16814294"
Received: from pae.iind.intel.com (HELO PAE-35.iind.intel.com) ([10.49.105.82])
 by fmviesa009.fm.intel.com with ESMTP; 14 Dec 2026 02:57:14 -0800
From: Anurag Mandal <anurag.mandal@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, Anurag Mandal <anurag.mandal@intel.com>
Subject: [PATCH v3 0/3] fix port close from VF reset event
Date: Mon, 14 Dec 2026 10:51:33 +0000
Message-Id: <cover.1797245083.git.anurag.mandal@intel.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

V3-changes:
 - patch 1: new
 - patch 2: report the event from an alarm, instead of at the end of the
  interrupt handler
 - patch 3: always wait for a running interrupt callback, instead of
  deferring its removal when called from it
V2-changes:
 - patch 5: fail PCI removal if a representor cannot be released
 - patch 8: new, report the VF reset event only once the interrupt
   handler is done with the device
 - patch 9 (patch 8 in v1): mention closing the port from the reset
   callback in the commit message

The 9 patch series fixes memory and resource leaks in the ixgbe PMD.
Patches 1-7 of v2 got accepted and alread applied. 
This patch series reworks the remaining two after review, and 
adds an ethdev fix they depend on.

An application may close or reset a VF port from its
RTE_ETH_EVENT_INTR_RESET callback. With v2, this still failed when:
- another callback is registered for the event: ethdev dispatches the
  event to it through the data pointer of the released port
- the callback resets then closes the port: the interrupt callback
  registered again by the reset is called in the same EAL dispatch,
  after the port is released

Patch 1 stops the ethdev event dispatch once the port is released.
Patch 2 reports the VF reset event from an alarm, so that the callbacks
no longer run inside the VF interrupt handler, and a reset or close can
unregister and register the interrupt callback right away. Patch 3 then
makes close wait for a running interrupt handler.

Anurag Mandal (3):
  ethdev: fix event dispatch after port release
  net/ixgbe: fix VF use after free in interrupt handler
  net/ixgbe: fix VF interrupt callback leak on close

 drivers/net/intel/ixgbe/ixgbe_ethdev.c | 20 ++++++++++++++++----
 lib/ethdev/ethdev_driver.c             |  3 +++
 2 files changed, 19 insertions(+), 4 deletions(-)

-- 
2.25.1


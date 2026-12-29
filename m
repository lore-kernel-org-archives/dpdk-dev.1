Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA37606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 08:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=As2XKXBN
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id B13A1401E4;
	Tue, 29 Dec 2026 09:02:07 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by mails.dpdk.org (Postfix) with ESMTPS id 29240400EC
 for <dev@dpdk.org>; Tue, 29 Dec 2026 09:02:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798531323; x=1830067323;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=keafTCZcxzH6frf1LaSKa/YYEZJnPZ3x1Rbr3i0IPnk=;
 b=As2XKXBNVl98SqUKgMDhExzsjEqn0k4fi37TJqZyg0o7d9qgaPAeCmxf
 d4+asxbAUVxdRNBUmKpvh4pxJTu+Do0YEnB5nTODON7OMOb5w5RSCPFHC
 JliNcyKITFK5HPkf8XdJGXngkIZgmjL+chGwcvs9bP98d2ab+SpPpnhPe
 Qk6JhQlb0kbzke1eOrmMBtwilBA7A6eMHwumx3xdJT5Lb5JZHMsD/53Sq
 B2mS7zMrkgTCK+zbJOC1CSNe7eRiiGzUC0rxmmKxQhNG+1nE3YeTz+nkF
 SFEdmsVrls78bHRAfJtoYQUb+B8BXivw+TumopdiCWlA4VUgXCWvH6sMd g==;
X-CSE-ConnectionGUID: +csyPFIvTi+ss2+chiDAUQ==
X-CSE-MsgGUID: 6nYCuAH6TfexT0Op/rzinw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="1153317"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="1153317"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 00:02:02 -0800
X-CSE-ConnectionGUID: Zkv4a63SRJKQoulpNv9XTw==
X-CSE-MsgGUID: zkFL33WqROewj6Ljxqffgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20697604"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa001.jf.intel.com with ESMTP; 29 Dec 2026 00:02:01 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com
Subject: [PATCH v4 1/3] ethdev: document Rx timestamp read index
Date: Tue, 29 Dec 2026 13:31:55 +0530
Message-ID: <b2df8e216178ba8539a0c535924ad679496481fa.1798530698.git.soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798530698.git.soumyadeep.hore@intel.com>
References: <cover.1798530698.git.soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The flags of rte_eth_timesync_read_rx_timestamp() were documented only
as the i40e Rx timesync register index, while ice, igc and idpf use them
as the Rx queue id.

Document that the timesync field of the received mbuf is to be passed,
and what it holds for each driver which uses it.

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 lib/ethdev/rte_ethdev.h | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/ethdev/rte_ethdev.h b/lib/ethdev/rte_ethdev.h
index 599299a781..a1cf9aab9a 100644
--- a/lib/ethdev/rte_ethdev.h
+++ b/lib/ethdev/rte_ethdev.h
@@ -5351,8 +5351,10 @@ int rte_eth_timesync_disable(uint16_t port_id);
  * @param timestamp
  *   Pointer to the timestamp struct.
  * @param flags
- *   Device specific flags. Used to pass the Rx timesync register index to
- *   i40e. Unused in igb/ixgbe, pass 0 instead.
+ *   Device specific flags. Pass the ``timesync`` field of the received mbuf
+ *   with the RTE_MBUF_F_RX_IEEE1588_TMST flag: it holds the Rx timesync
+ *   register index on i40e and the Rx queue id on ice, igc and idpf.
+ *   It is unused by other drivers.
  *
  * @return
  *   - 0: Success.
-- 
2.43.0


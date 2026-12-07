Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CBC606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon,  7 Dec 2026 09:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IT/OuASy
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 56408402D6;
	Mon,  7 Dec 2026 10:02:34 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by mails.dpdk.org (Postfix) with ESMTPS id 2FDCF40264
 for <dev@dpdk.org>; Mon,  7 Dec 2026 10:02:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796634152; x=1828170152;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=AtyjKYBYTBDVzgLeUAn6fJTqZdk22wf0wdQ1bv7h2rE=;
 b=IT/OuASyyFDhqbx+RNyVegNFWXBd49J7szP3dVFw/XyPHZgtPgGPU/WS
 lafUgahcgKlX1LUjVewmpaelV3hVtPq+TAnsVBYmV+sxRkEFHNB6D0HKX
 cUKNkAC3/VuPbNHeY5yCwzEJ6CCecd7KkA/pYfiN28/k+yu3mBJuiN7Em
 9HPexW1nRXA2TxChPNjwnUQ88n23V4I5m5SIkGRueB93Q3Dvmybp5vhuS
 F0g0W6G9d8MSATWoW4eK2MXedS7XXbnnmYMcuIZvLfrficRRwqUUznIml
 gcdNjHsXFZWBeWDekKENw4injHLpn7Yj+4JqxJLtBweKiEme1WiAC+asJ w==;
X-CSE-ConnectionGUID: PHQSHtwJQAGBc0LPe2I8vQ==
X-CSE-MsgGUID: jnWHHhMURgKfPdMMklypYg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5546005"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5546005"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 01:02:30 -0800
X-CSE-ConnectionGUID: EHwJIPV4RFqu3PvOKCWb5g==
X-CSE-MsgGUID: 5kdlWBiKQ+GXVQ0Mc+PuGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15118202"
Received: from icx008-fc43.iind.intel.com ([10.190.212.196])
 by orviesa009.jf.intel.com with ESMTP; 07 Dec 2026 01:02:29 -0800
From: Rajesh Kumar <rajesh3.kumar@intel.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com,
	aman.deep.singh@intel.com
Subject: [PATCH v2 0/1] net/e1000: limit 2.5G inter-packet gap workaround to
 I225
Date: Mon,  7 Dec 2026 14:30:03 +0530
Message-ID: <20261207090004.870018-1-rajesh3.kumar@intel.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261113084726.4059806-1-rajesh3.kumar@intel.com>
References: <20261113084726.4059806-1-rajesh3.kumar@intel.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The igc link update path unconditionally widens the transmit
inter-packet gap (TIPG.IPGT 0x08 -> 0x0b, 12 -> 15 byte times)
whenever the link comes up at 2.5 Gb/s.

This is a workaround for an erratum in early I225 steppings, where
a back-to-back I225 receiver can drop packets arriving with an IPG
below 8 bytes. Applying it to every 2.5G-capable device costs about
0.2% of small-frame transmit rate on I226 and fixed I225 steppings,
which do not need it.

This patch gates the workaround on I225 device IDs with revision_id
below E1000_REVISION_2, and restores the default gap at other speeds
so a renegotiated link does not keep the widened value.

The igc driver has since been merged into net/e1000; this series is
based on that layout and uses the shared e1000 base definitions.

Rajesh Kumar (1):
  net/e1000: limit 2.5G inter-packet gap workaround to I225

 drivers/net/intel/e1000/igc_ethdev.c | 46 ++++++++++++++++++++++++++--
 1 file changed, 43 insertions(+), 3 deletions(-)

-- 
2.43.0


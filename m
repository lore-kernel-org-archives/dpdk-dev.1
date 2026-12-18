Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A4F606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 10:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GxmEStci
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 47C57402B6;
	Fri, 18 Dec 2026 11:03:27 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by mails.dpdk.org (Postfix) with ESMTPS id 089BE4003C
 for <dev@dpdk.org>; Fri, 18 Dec 2026 11:03:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797588206; x=1829124206;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=de9MTT8YAuw8hrt6UKRYnAupS0K5IYAAr1ELKkTMzAs=;
 b=GxmEStci32Z2C0s9zKIpvXtwPYNM7y5pst9OPI7EnJkWLZCtGaWI+Z+H
 TiT/P0NQ+K9oRsiCyNjiqhynDSlas9cVlewrYakZfvEZPvfOXqX1oUgcN
 RFYD0jsHdZlL4oXxULbakr7SiQw+Ibn49/G5U9ls52MB0lwTgoaEyUgZv
 IXvXdMS6Zwuffu3zdlWx9vHoesTiTZa0CGljF8h7IH8X2nCfseBbVnNCS
 Ic5cogzSUKYT4LzjVdEEZ83iktoaZuCA3YrJT8lFQDS6k/EHEFZ73kx85
 B4Ng+2eqB3wLkmA2aTfMAnkAAp2N2b6PnDXX2mmoky6kqFK6+06iriqT+ g==;
X-CSE-ConnectionGUID: HIgUeUtkTjWCIUGsYmKJWA==
X-CSE-MsgGUID: MFmsMvrET5qoIZCSRHor0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1501963"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1501963"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:03:24 -0800
X-CSE-ConnectionGUID: u9DDwCUtRvKk8rULqcGykw==
X-CSE-MsgGUID: 34Vw/i2+QguX9T2+QVEdGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17844661"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa008.jf.intel.com with ESMTP; 18 Dec 2026 02:03:23 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com
Subject: [PATCH v2 0/2] examples/ptpclient: fix port loop and support vector Rx
Date: Fri, 18 Dec 2026 15:33:16 +0530
Message-ID: <cover.1797358979.git.soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214065050.2451716-2-soumyadeep.hore@intel.com>
References: <20261214065050.2451716-2-soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 1 fixes the loop over the PTP enabled ports, which used the port
id as loop index and overwrote it, skipping ports or ending early with
non contiguous port ids or more than one port. It is a standalone fix
for stable.

Patch 2 makes ptpclient receive in bursts, as vector Rx paths return no
packet for one-packet bursts, and takes the SYNC receive time from the
per-packet mbuf timestamp when the device clock is in PTP time, so that
it stays correct with several PTP frames in a burst.

On ice, patch 2 needs the driver patch sent separately, which adds PTP
support to the vector Rx paths and re-enables the timestamp offload
there:
  net/ice: support PTP and Rx timestamp on vector path

v2:
* Added patch 1, as suggested in the v1 review.
* Patch 2: use the mbuf timestamp only if rte_eth_read_clock(), which
  has the same unit, matches the PTP time, as its unit is device
  specific.

Soumyadeep Hore (2):
  examples/ptpclient: fix port loop index
  examples/ptpclient: support vector Rx paths

 doc/guides/sample_app_ug/ptpclient.rst |  8 ++-
 examples/ptpclient/ptpclient.c         | 86 +++++++++++++++++++++-----
 2 files changed, 77 insertions(+), 17 deletions(-)

-- 
2.43.0


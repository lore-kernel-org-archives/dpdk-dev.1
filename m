Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473E0606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 06:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MRoj18/z
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 80BE640ECF;
	Tue,  8 Dec 2026 07:30:15 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by mails.dpdk.org (Postfix) with ESMTPS id 058FD402A3
 for <dev@dpdk.org>; Tue,  8 Dec 2026 07:30:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796711415; x=1828247415;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=rQDDejm5xUJZxEC6GUZVOAkL08gQapIcW2PbnbsvodQ=;
 b=MRoj18/z6g4zgOXAFFqww6c1COeAeswZFFUO4tqbL2bNxUxlevs/or72
 x2kFxrXbZ0maOy0xUjMBd7rOqjIj5/jG3AMehXAaribStfhyXkjdF8Fdv
 A/iXtqKEb+sN1KS3XNBB/9EAFUNTagIUMFmQy5TZT7UM/g0kMbBdBCi+Z
 NO7qIzyytHZnsn/Mchia+suxUsznm8AmBBLBjddo/UtCBLzB+yLTANj65
 RN9HEdeNtKj/0KuqUVnZw+HOy0H0lbBVg9cygd0P5z+qIFcHkEzY015KO
 2eTmp4HPuStGw7Bc9MXuT2wExRUpMmqInNRwsNIcW4YZsIHTZL0Z0NEtw A==;
X-CSE-ConnectionGUID: 85AfTM4aTR2Bsk4e6DvXCw==
X-CSE-MsgGUID: 4bC/AYNVQFyIBuyr4Grw0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5524894"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5524894"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 22:30:13 -0800
X-CSE-ConnectionGUID: nE04UbgCQYCchLx4+2GZjw==
X-CSE-MsgGUID: hghK+sZ0TzSGW1h9EPQmDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16636402"
Received: from npg-npf-wlpr-srv19.iind.intel.com ([10.190.212.201])
 by fmviesa011.fm.intel.com with ESMTP; 07 Dec 2026 22:30:12 -0800
From: Shaiq Wani <shaiq.wani@intel.com>
To: dev@dpdk.org,
	bruce.richardson@intel.com,
	aman.deep.singh@intel.com
Subject: [PATCH v2 0/3] net/cpfl: fix CPCHNL2 function type handling
Date: Tue,  8 Dec 2026 12:00:04 +0530
Message-Id: <20261208063007.1388249-1-shaiq.wani@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261119055253.3457200-1-shaiq.wani@intel.com>
References: <20261119055253.3457200-1-shaiq.wani@intel.com>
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CPCHNL2 function type is encoded differently by the MEV and MMG
control planes: MEV uses PF=2/VF=0, MMG and vCPF use PF=0/VF=1. The
cpfl driver hardcodes the MEV constants, so on MMG the vport-map keys
it builds never match the entries created from control plane events,
and the vport list/info requests it sends carry a function type the
MMG control plane does not recognise.

Patch 1 adds a cpfl_func_type_pf() helper and fixes cpfl_get_vsi_id(),
which broke flow validation on MMG.

Patch 2 is independent of the device: cpfl_repr_vport_map_update()
used the VF function type for PF representors and left vf_id
uninitialized, so the stored key never matched the CPCHNL2 vport
created/destroyed events for the same vport. This changes the key
stored for PF representors on MEV as well.

Patch 3 adds cpfl_func_type_vf() and converts every representor call
site to the helpers.

v1 was a single patch touching only cpfl_get_vsi_id().

v2:
- Move the device check into cpfl_func_type_pf() and key it on
  CPFL_DEV_ID_MEV, the only device using the legacy encoding, so the
  helper is also right for vCPF without a per-device list.
- Add patch 2: fix the PF/VF mix-up and uninitialized vf_id in
  cpfl_repr_vport_map_update().
- Add patch 3: cpfl_func_type_vf() helper, convert every representor
  call site.

Shaiq Wani (3):
  net/cpfl: fix VSI lookup on MMG devices
  net/cpfl: fix PF representor vport map key
  net/cpfl: fix representor function type on MMG devices

 drivers/net/intel/cpfl/cpfl_ethdev.h      | 17 ++++++++++++++-
 drivers/net/intel/cpfl/cpfl_representor.c | 26 ++++++++++++-----------
 2 files changed, 30 insertions(+), 13 deletions(-)

-- 
2.34.1


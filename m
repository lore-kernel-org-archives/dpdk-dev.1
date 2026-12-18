Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBB0606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 10:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HzeMU87G
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 3F4BD40636;
	Fri, 18 Dec 2026 11:03:29 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by mails.dpdk.org (Postfix) with ESMTPS id B6F1F4003C;
 Fri, 18 Dec 2026 11:03:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797588207; x=1829124207;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=AjQhyWdImDVfkCf0I0ZUFvlYlJalqkqxJUsU7zUXG0I=;
 b=HzeMU87G1O0dLqW0RoOlG9uOBlnxnJ6/H73n5WF7mT1B2WHqTZ49/ErD
 SDPiYj7LTIMJa2zUCfhUA2ZVcRQIIAr94T++UU8WKBEVX3UZkO4Mlj6HX
 8p8rNYoqB5pz8TTCLqFrsT9zPhqKajuFOtjXRJXOKtAUUiM1YYmlstz/S
 /DHOVgsqh/QpqT/h0uHfv5vfAZPH5evBEg0VOdbowOOQIiOmR8zVlEU4S
 LRI1NTBGPFQMvvbf9piSoGgduT5OZuYQaU002yi0sxCQLNCb2LI//iiRX
 n9IsIGowE4tVR091VPJoTqQbZAJsr87A7ZlAhb/i/uGbkolEJO2mDdvtI w==;
X-CSE-ConnectionGUID: w3PuIjWETMagiLwyAxbxBQ==
X-CSE-MsgGUID: 0ZuXRmv8RruwdPScaxf43w==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1501965"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1501965"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:03:26 -0800
X-CSE-ConnectionGUID: jaB4ApaDTtmxdZcGeyKwUw==
X-CSE-MsgGUID: HNwsNsoSSxq7XCj3p24e5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17844666"
Received: from gnrd03.iind.intel.com ([10.190.213.135])
 by orviesa008.jf.intel.com with ESMTP; 18 Dec 2026 02:03:25 -0800
From: Soumyadeep Hore <soumyadeep.hore@intel.com>
To: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com
Cc: manoj.kumar.subbarao@intel.com,
	stable@dpdk.org
Subject: [PATCH v2 1/2] examples/ptpclient: fix port loop index
Date: Fri, 18 Dec 2026 15:33:17 +0530
Message-ID: <5471d4678c111a9b9fa00e17df3ca8ba9390dc57.1797358979.git.soumyadeep.hore@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797358979.git.soumyadeep.hore@intel.com>
References: <cover.1797358979.git.soumyadeep.hore@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The loop over the PTP enabled ports used the port id as loop index and
overwrote it with the port id of the current entry. With non
contiguous port ids or more than one enabled port, ports were skipped
or the loop ended early.

Use a separate index for the enabled ports array.

Fixes: ab129e9065a5 ("examples/ptpclient: add minimal PTP client")
Cc: stable@dpdk.org

Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
---
 examples/ptpclient/ptpclient.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/examples/ptpclient/ptpclient.c b/examples/ptpclient/ptpclient.c
index 59ce892742..bc4f280004 100644
--- a/examples/ptpclient/ptpclient.c
+++ b/examples/ptpclient/ptpclient.c
@@ -570,6 +570,7 @@ static void
 lcore_main(void)
 {
 	uint16_t portid;
+	uint8_t i;
 	unsigned nb_rx;
 	struct rte_mbuf *m;
 
@@ -580,9 +581,9 @@ lcore_main(void)
 
 	while (!force_quit) {
 		/* Read packet from RX queues. 8< */
-		for (portid = 0; portid < ptp_enabled_port_nb; portid++) {
+		for (i = 0; i < ptp_enabled_port_nb; i++) {
 
-			portid = ptp_enabled_ports[portid];
+			portid = ptp_enabled_ports[i];
 			nb_rx = rte_eth_rx_burst(portid, 0, &m, 1);
 
 			if (likely(nb_rx == 0))
-- 
2.43.0


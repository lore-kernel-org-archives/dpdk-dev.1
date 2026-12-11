Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BBA606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 13:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=aakLZZZI
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9AD6B402E7;
	Fri, 11 Dec 2026 14:04:01 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 03B78402A4
 for <dev@dpdk.org>; Fri, 11 Dec 2026 14:04:01 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id B75FC60000A5;
 Fri, 11 Dec 2026 14:04:00 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 58oSJ4KdUWX9; Fri, 11 Dec 2026 14:04:00 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id 145566000482;
 Fri, 11 Dec 2026 14:03:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 145566000482
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796994239;
 bh=7lBTf//G+BTNkIXIGMs2/sHEnoF0eWs51Lia2kPblgY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=aakLZZZIcFxk0hyM+DhftSBYR4ytijY/c9OhHlldcXtFoaOKl2oWRnX+ridwk+i85
 rolhXKeqZxy3q4NbLdeLZKZyo7MchdcxUa1AIFYuQow7y5TnETgPkgBOqWi5RlVi7S
 uoAIFJjNa4VsQha+dIXy80Mtbi6kTUifZheDz9hQTfzoKGIQSgUyYOfuEKAKlBVuja
 ddrNVSLgqfoIASDURi+20nzJHYk+vBQkcEY8PjPyMaauLYJWEkAkIwz2Oy5N/BAAz+
 OAIWW9oSe7tnqutckSIoijH6O/48Q3eunQomaM/iG9URImLrcjoTMc/Emz6/nSx207
 tFhnrRDHvUBfw==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 0096518000B6;
 Fri, 11 Dec 2026 21:03:57 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH v2 0/6] DPAA2 Rx and event Rx fixes (part 1)
Date: Fri, 11 Dec 2026 18:33:50 +0530
Message-ID: <20261211130356.88574-1-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series is the first part of the v2 DPAA2 fix set.

The original series was split into multiple smaller series to simplify
review. This part contains fixes related to Rx annotation handling,
event Rx processing, flow item allocation, VLAN metadata propagation,
scatter-gather conversion, and DPAA2 event priority mapping.

Changes in v2:
- Split the original 60-patch series into smaller reviewable sets.
- No functional changes in this subset.

Jun Yang (6):
  net/dpaa2: fix flow item allocation for END
  net/dpaa2: fix Rx annotation fast-path checks
  net/dpaa2: fix annotation prefetch in event Rx
  drivers: fix DPAA2 event priority mapping
  net/dpaa2: fix VLAN metadata for scattered Rx
  net/dpaa2: fix scatter-gather conversion in event Rx

 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h      |   9 +-
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c  |   3 +-
 drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h |  19 ++-
 drivers/net/dpaa2/dpaa2_ethdev.c             |   5 +-
 drivers/net/dpaa2/dpaa2_flow.c               |   8 +-
 drivers/net/dpaa2/dpaa2_rxtx.c               | 149 +++++++++++++------
 6 files changed, 137 insertions(+), 56 deletions(-)

-- 
2.43.0


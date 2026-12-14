Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6620E606A327
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 10:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=I1Ysy9iK
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 700BE40074;
	Mon, 14 Dec 2026 11:12:55 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id E38294002B
 for <dev@dpdk.org>; Mon, 14 Dec 2026 11:12:52 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id AFFD160000B0;
 Mon, 14 Dec 2026 11:12:52 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lUTf_ZNEg9Jm; Mon, 14 Dec 2026 11:12:50 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id 7647D6000094;
 Mon, 14 Dec 2026 11:12:50 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 7647D6000094
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1797243170;
 bh=E/cA0qGQMBuq3W/AvnVcsfSIznyIq03UKhoX7pJnT44=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=I1Ysy9iKZdlhL/NR1b6/W7AUx962qph9j/2fXIu9U4+vcWrGvbjBwBObieSRf5K+B
 N+8tPws/OOOaI4FXxzREvJz2Hjg+SwtqOdlW6Nvnb/xgon5/hA8N3lDDJS1A699Jt/
 kRCugXlIDqFBsx86mLcAFQzQvnteroZCj1bXO1FjxUFT68e5OdTK+IIyexP3mvM27x
 8T+a8wzLYdJFFiDjXdU6svHfUuceXRB8KqQP6o/CA905AMsj18KRGJy1ihLZf4rouv
 IQwdYx11bWNCJ8Ee8+ViK1GPGUck6vpKIFaJ/kiCAUUD+QlkadZGPWwuqzWdDx8Yfz
 4UQai9Wq7omMg==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id A04E71800079;
 Mon, 14 Dec 2026 18:12:49 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH v3-S1 0/6] net/dpaa2: Rx and event Rx fixes
Date: Mon, 14 Dec 2026 15:42:42 +0530
Message-ID: <20261214101248.940244-1-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211130356.88574-1-prashant.gupta_3@nxp.com>
References: <20261211130356.88574-1-prashant.gupta_3@nxp.com>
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

This series is the first part of the DPAA2 fix set, originally
submitted as a 60-patch series and split into smaller sets to
simplify review.

This part contains fixes related to Rx annotation handling,
event Rx processing, flow item allocation, VLAN metadata decoding,
scatter-gather conversion, and DPAA2 event priority mapping.

Changes in v3:
- Address review comments on Rx annotation fast-path checks.
- Update annotation definitions and comments for consistency.
- Rework VLAN metadata decoding and remove the unnecessary
  segment walk.
- Simplify VLAN TCI extraction using rte_pktmbuf_read().
- Document the packet type correction for VLAN and QinQ frames.

Changes in v2:
- Split the original 60-patch series into smaller reviewable sets.
- No functional changes in this subset.

Jun Yang (6):
  net/dpaa2: fix flow item allocation for END
  net/dpaa2: fix Rx annotation fast-path checks
  net/dpaa2: fix annotation prefetch in event Rx
  drivers: fix DPAA2 event priority mapping
  net/dpaa2: fix Rx VLAN metadata decoding
  net/dpaa2: fix scatter-gather conversion in event Rx

 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h      |   9 +-
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c  |   3 +-
 drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h |  23 ++-
 drivers/net/dpaa2/dpaa2_ethdev.c             |   5 +-
 drivers/net/dpaa2/dpaa2_flow.c               |   8 +-
 drivers/net/dpaa2/dpaa2_rxtx.c               | 140 +++++++++++++------
 6 files changed, 130 insertions(+), 58 deletions(-)

-- 
2.43.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848E4606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 12:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=fNQv7cPL
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3138A40276;
	Wed,  9 Dec 2026 13:06:14 +0100 (CET)
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
 by mails.dpdk.org (Postfix) with ESMTPS id CAA7B4026D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 13:06:12 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva129.nxp.com (Postfix) with ESMTP id 8C20E600009C;
 Wed,  9 Dec 2026 13:06:12 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w2Qo4hbqKk0o; Wed,  9 Dec 2026 13:06:12 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva129.nxp.com (Postfix) with ESMTP id D82296000091;
 Wed,  9 Dec 2026 13:06:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com D82296000091
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796817972;
 bh=2Ny9IxRq0VKSAyDeR5V1izaRe7+zm836aWxpoMLcYd4=;
 h=From:To:Cc:Subject:Date:From;
 b=fNQv7cPLT5LkQ/HVq1m1FagXqlcyRdd2uH+LBLaQh2AxU0AoM48QuojJ7jMBmSdZE
 cbo5t7jYsc/KtCbtGPlFxZSa5dMjVG+LWxrQWivfcnXG6wxi2iN6EN1whhdFA1Z/ip
 CNyF7KwHDnhjFrRKSk9HDfe55C+2rhyoCc1wegA0q+dqUr7e0he3GSk1F1NfAmIRZs
 KWSJZ2/kPmlEH/W4ceJwlNsWyVPXvqsFW4r2sfm43F28u0Y2ta5Q1URGMuN3kKlrJZ
 j+n/QxWx1wKqvOGGJ3f38aA//hk5g4NFVq+USt9vg2BcrKfMZkFCoewvFmVEVaY5oy
 BJWt6AII4qN5Q==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id B26E218000B6;
 Wed,  9 Dec 2026 20:06:10 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 0/9] eventdev: cleanup examples and fix eth Tx adapter issues
Date: Wed,  9 Dec 2026 17:35:59 +0530
Message-ID: <20261209120608.1859214-1-prashant.gupta_3@nxp.com>
X-Mailer: git-send-email 2.43.0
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

This series improves the eventdev sample applications by reducing
code duplication between l2fwd-event and l3fwd, introducing common
eventdev setup helpers, and adding support for configurable event
dequeue timeout values.

The series also includes fixes in the event Ethernet Tx adapter
covering adapter release handling and port array management. In
addition, a documentation fix is included for eventdev port
link/unlink callback behavior.

Summary:
- Fix eventdev port link/unlink callback documentation.
- Fix dequeue depth handling in l2fwd-event internal port mode.
- Introduce common eventdev helper APIs shared by examples.
- Refactor l2fwd-event to use common eventdev setup code.
- Refactor l3fwd to use common eventdev setup code.
- Simplify l3fwd event-mode Ethernet initialization.
- Add configurable event dequeue timeout support.
- Fix eth Tx adapter release lifecycle handling.
- Fix eth Tx adapter port array indexing and resize logic.

Testing:
- Build-tested on NXP DPAA2 platform.
- Validated l2fwd-event and l3fwd event-mode execution.
- Verified event Ethernet Tx adapter functional behavior.

*** BLURB HERE ***

Jun Yang (9):
  eventdev: fix port link and unlink callback documentation
  examples/l2fwd-event: fix internal port dequeue depth
  examples/common: add shared eventdev setup helpers
  examples/l2fwd-event: reuse common eventdev setup
  examples/l3fwd: reuse common eventdev setup
  examples/l3fwd: unify Ethernet setup and event dispatch
  examples: add configurable event dequeue timeout
  eventdev/eth_tx: fix adapter release lifecycle
  eventdev/eth_tx: fix port array indexing and resizing

 app/test/test_event_eth_tx_adapter.c          | 157 ++++++
 doc/guides/sample_app_ug/l2_forward_event.rst |  32 +-
 doc/guides/sample_app_ug/l3_forward.rst       |  23 +
 examples/common/event/eventdev_common.c       | 531 ++++++++++++++++++
 examples/common/event/eventdev_common.h       | 135 +++++
 examples/l2fwd-event/Makefile                 |  10 +-
 examples/l2fwd-event/l2fwd_common.c           |  50 +-
 examples/l2fwd-event/l2fwd_common.h           |   6 +-
 examples/l2fwd-event/l2fwd_event.c            | 228 +++-----
 examples/l2fwd-event/l2fwd_event.h            |  74 +--
 examples/l2fwd-event/l2fwd_event_generic.c    | 358 ------------
 .../l2fwd-event/l2fwd_event_internal_port.c   | 327 -----------
 examples/l2fwd-event/main.c                   |  61 +-
 examples/l2fwd-event/meson.build              |   5 +-
 examples/l3fwd/Makefile                       |   9 +-
 examples/l3fwd/l3fwd.h                        |  13 +
 examples/l3fwd/l3fwd_em.c                     |  82 +--
 examples/l3fwd/l3fwd_event.c                  | 357 ++----------
 examples/l3fwd/l3fwd_event.h                  |  69 +--
 examples/l3fwd/l3fwd_event_generic.c          | 319 -----------
 examples/l3fwd/l3fwd_event_internal_port.c    | 321 -----------
 examples/l3fwd/l3fwd_fib.c                    |  67 +--
 examples/l3fwd/l3fwd_lpm.c                    |  79 +--
 examples/l3fwd/main.c                         | 264 ++++++---
 examples/l3fwd/meson.build                    |   5 +-
 lib/eventdev/eventdev_pmd.h                   |  23 +-
 lib/eventdev/rte_event_eth_tx_adapter.c       |  87 ++-
 lib/eventdev/rte_event_eth_tx_adapter.h       |   8 +
 28 files changed, 1449 insertions(+), 2251 deletions(-)
 create mode 100644 examples/common/event/eventdev_common.c
 create mode 100644 examples/common/event/eventdev_common.h
 delete mode 100644 examples/l2fwd-event/l2fwd_event_generic.c
 delete mode 100644 examples/l2fwd-event/l2fwd_event_internal_port.c
 delete mode 100644 examples/l3fwd/l3fwd_event_generic.c
 delete mode 100644 examples/l3fwd/l3fwd_event_internal_port.c

-- 
2.43.0


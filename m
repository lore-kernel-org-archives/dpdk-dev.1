Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDA4606A322
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 08:10:50 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4C21240BA2;
	Fri,  4 Dec 2026 09:10:15 +0100 (CET)
Received: from out28-4.mail.aliyun.com (out28-4.mail.aliyun.com [115.124.28.4])
 by mails.dpdk.org (Postfix) with ESMTPS id BA0A240A67
 for <dev@dpdk.org>; Fri,  4 Dec 2026 09:10:11 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.08132932|-1; CH=green;
 DM=|CONTINUE|false|; DS=CONTINUE|ham_alarm|0.0838676-0.00374569-0.912387;
 FP=16308051139388683956|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033037026024; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=2; RT=2; SR=0; TI=SMTPD_---.kGSbphk_1796371798; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kGSbphk_1796371798 cluster:ay29) by smtp.aliyun-inc.com;
 Fri, 04 Dec 2026 16:10:05 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Subject: [PATCH v3 00/11] net/nbl: add Draco support
Date: Fri,  4 Dec 2026 16:09:44 +0800
Message-ID: <20261204080956.923866-1-dimon.zhao@nebula-matrix.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126073430.3168813-1-dimon.zhao@nebula-matrix.com>
References: <20261126073430.3168813-1-dimon.zhao@nebula-matrix.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for Nebulamatrix Draco adapters to the NBL PMD.

Changes in v3:
- Fold the Leonis Tx VLAN fallback stride fix and its size check into
  the Tx/Rx burst patch so the series applies directly to dpdk-next-net.

Changes in v2:
- Defer Draco PCI matching until the Tx and Rx burst paths are available.
- Use the same coexistence check in the PF and channel paths. Keep the
  product type in the channel manager and align the GET_VSI_ID mailbox
  response with the kernel driver.
- Use the 16-byte Draco Rx extension header from datapath enablement and
  apply the configured Rx VLAN strip state at port start.
- Extend narrow Draco hardware counters to 64 bits across samples.
- Keep the Leonis Tx fallback stride fix in its standalone patch and
  check the Leonis VLAN fallback header size at compile time.
- Add the Draco entry to the DPDK 27.03 release notes.

Dimon Zhao (11):
  net/nbl: prepare common interfaces for draco
  net/nbl: add draco HW layer
  net/nbl: add draco channel layer
  net/nbl: add draco resource layer
  net/nbl: add draco dispatch layer
  net/nbl: add draco device layer
  net/nbl: support draco queue setup and release
  net/nbl: support draco Tx and Rx burst
  net/nbl: support draco stats and xstats
  net/nbl: support draco hardware VLAN offload
  doc: update nbl driver guide for draco

 doc/guides/nics/nbl.rst                       |   8 +
 doc/guides/rel_notes/release_27_03.rst        |   6 +
 drivers/net/nbl/meson.build                   |   2 +
 drivers/net/nbl/nbl_core.c                    |  19 +-
 drivers/net/nbl/nbl_core.h                    |  10 +
 drivers/net/nbl/nbl_dev/nbl_dev.c             | 288 ++++++++++++++----
 drivers/net/nbl/nbl_dev/nbl_dev.h             |  12 +-
 drivers/net/nbl/nbl_dispatch.c                | 187 +++++++++---
 drivers/net/nbl/nbl_dispatch.h                |   1 +
 drivers/net/nbl/nbl_ethdev.c                  |   9 +
 drivers/net/nbl/nbl_hw/nbl_channel.c          | 139 +++++----
 drivers/net/nbl/nbl_hw/nbl_channel.h          |  90 ++++--
 drivers/net/nbl/nbl_hw/nbl_hw.h               |   4 +
 .../nbl_hw/nbl_hw_draco/nbl_hw_draco_snic.c   | 244 +++++++++++++++
 .../nbl_hw/nbl_hw_draco/nbl_hw_draco_snic.h   |  62 ++++
 .../nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.c   | 279 +++++++++++++++++
 .../nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.h   |  10 +
 drivers/net/nbl/nbl_hw/nbl_resource.h         |  75 +++++
 drivers/net/nbl/nbl_hw/nbl_txrx.c             |  79 ++++-
 drivers/net/nbl/nbl_include/nbl_def_channel.h |  17 +-
 .../net/nbl/nbl_include/nbl_def_dispatch.h    |   5 +-
 drivers/net/nbl/nbl_include/nbl_def_hw.h      |   5 +
 .../net/nbl/nbl_include/nbl_def_resource.h    |   4 +
 drivers/net/nbl/nbl_include/nbl_include.h     |  11 +
 24 files changed, 1352 insertions(+), 214 deletions(-)
 create mode 100644 drivers/net/nbl/nbl_hw/nbl_hw_draco/nbl_hw_draco_snic.c
 create mode 100644 drivers/net/nbl/nbl_hw/nbl_hw_draco/nbl_hw_draco_snic.h
 create mode 100644 drivers/net/nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.c
 create mode 100644 drivers/net/nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.h


base-commit: baff659fce98bdabe904c4061970a03fdc0f9b6f
-- 
2.53.0


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00FD1606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 03:01:24 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 907E440ED1;
	Fri, 11 Dec 2026 04:01:14 +0100 (CET)
Received: from out28-73.mail.aliyun.com (out28-73.mail.aliyun.com
 [115.124.28.73])
 by mails.dpdk.org (Postfix) with ESMTPS id 3DA46402A4
 for <dev@dpdk.org>; Fri, 11 Dec 2026 04:01:11 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07583252|-1; CH=green;
 DM=|CONTINUE|false|; DS=CONTINUE|ham_alarm|0.101001-0.00469619-0.894303;
 FP=15011054024833679286|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033045038069; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=2; RT=2; SR=0; TI=SMTPD_---.kLDTZi3_1796958057; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kLDTZi3_1796958057 cluster:ay29) by smtp.aliyun-inc.com;
 Fri, 11 Dec 2026 11:01:06 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Subject: [PATCH v5 00/11] net/nbl: add Draco support
Date: Fri, 11 Dec 2026 11:00:40 +0800
Message-ID: <20261211030052.2011376-1-dimon.zhao@nebula-matrix.com>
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

All supported features in this series were tested on physical Leonis and
Draco adapters. The tests covered PF and VF operation, packet forwarding,
statistics and extended statistics, VLAN offloads, MTU, promiscuous mode,
and device information.

Changes in v5:
- Rebase on dpdk-next-net for-main, which includes the Leonis Tx VLAN
  fallback and resource ops cleanup fixes.
- Use the upstream Tx header slot stride and retain the compile-time
  size check in this series.

Changes in v4:
- Flush mailbox writes by reading back the register just written.
- Use prefixed access macros only for mailbox fields whose offsets
  differ between Leonis and Draco.
- Carry the VSI type in GET_VSI_ID and document how the kernel obtains
  the source function ID.
- Check the doorbell index limit at compile time and honor the Rx VLAN
  strip setting when reporting Draco packet metadata.
- Read hardware xstats outside the lock and fix cleanup on initialization
  failure.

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
 drivers/net/nbl/nbl_dev/nbl_dev.c             | 339 ++++++++++++++----
 drivers/net/nbl/nbl_dev/nbl_dev.h             |  15 +-
 drivers/net/nbl/nbl_dispatch.c                | 194 +++++++---
 drivers/net/nbl/nbl_dispatch.h                |   1 +
 drivers/net/nbl/nbl_ethdev.c                  |   9 +
 drivers/net/nbl/nbl_hw/nbl_channel.c          | 125 ++++---
 drivers/net/nbl/nbl_hw/nbl_channel.h          |  53 ++-
 drivers/net/nbl/nbl_hw/nbl_hw.h               |   4 +
 .../nbl_hw/nbl_hw_draco/nbl_hw_draco_snic.c   | 244 +++++++++++++
 .../nbl_hw/nbl_hw_draco/nbl_hw_draco_snic.h   |  62 ++++
 .../nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.c   | 279 ++++++++++++++
 .../nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.h   |  10 +
 .../nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c |   3 +-
 .../nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.h |   1 -
 drivers/net/nbl/nbl_hw/nbl_resource.h         |  75 ++++
 drivers/net/nbl/nbl_hw/nbl_txrx.c             |  73 +++-
 drivers/net/nbl/nbl_include/nbl_def_channel.h |  21 +-
 .../net/nbl/nbl_include/nbl_def_dispatch.h    |   7 +-
 drivers/net/nbl/nbl_include/nbl_def_hw.h      |   5 +
 .../net/nbl/nbl_include/nbl_def_resource.h    |   6 +-
 drivers/net/nbl/nbl_include/nbl_include.h     |  15 +
 26 files changed, 1404 insertions(+), 182 deletions(-)
 create mode 100644 drivers/net/nbl/nbl_hw/nbl_hw_draco/nbl_hw_draco_snic.c
 create mode 100644 drivers/net/nbl/nbl_hw/nbl_hw_draco/nbl_hw_draco_snic.h
 create mode 100644 drivers/net/nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.c
 create mode 100644 drivers/net/nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.h

-- 
2.53.0


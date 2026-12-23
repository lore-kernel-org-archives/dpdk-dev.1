Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27369606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 03:04:14 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 5B54F4018A;
	Wed, 23 Dec 2026 04:04:12 +0100 (CET)
Received: from out28-219.mail.aliyun.com (out28-219.mail.aliyun.com
 [115.124.28.219])
 by mails.dpdk.org (Postfix) with ESMTPS id B385D4018A
 for <dev@dpdk.org>; Wed, 23 Dec 2026 04:04:10 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07466897|-1; CH=green;
 DM=|CONTINUE|false|; DS=CONTINUE|ham_alarm|0.0572395-0.00220867-0.940552;
 FP=13858121417732157366|0|0|0|0|-1|-1|-1;
 HT=maildocker-contentspam033037034254; MF=dimon.zhao@nebula-matrix.com; NM=1;
 PH=DS; RN=2; RT=2; SR=0; TI=SMTPD_---.kUACalr_1797995044; 
Received: from
 dimonzhao-1.NEBULA-MATRIX.COM(mailfrom:dimon.zhao@nebula-matrix.com
 fp:SMTPD_---.kUACalr_1797995044 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 23 Dec 2026 11:04:05 +0800
From: Dimon Zhao <dimon.zhao@nebula-matrix.com>
To: dev@dpdk.org
Cc: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Subject: [PATCH v7 00/12] net/nbl: add Draco support
Date: Wed, 23 Dec 2026 11:03:43 +0800
Message-ID: <20261223030356.1763796-1-dimon.zhao@nebula-matrix.com>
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

Tested on physical Leonis and Draco adapters. Leonis testing covered
both PFs in coexistence mode, PF1 in standalone mode, and VFs from
both PFs in standalone mode. Draco testing for this revision covered
both PFs in coexistence mode and VFs in standalone mode.

Tests covered probe, Tx and Rx with 1024 descriptors, four-queue RSS,
stats and xstats, PF VLAN stripping and insertion, MTU up to 9000,
PF promiscuous mode, and device information.

On Draco, the Tx priority packet xstat matched the 64-bit MAC counter
across a hardware counter wrap while the DPDK port was running.

Changes in v7
- Move the shared Tx and Rx doorbell changes into a preparation patch
  ahead of Draco enablement. Use the same encoder for the initial Rx
  doorbell and retain its little-endian write.
- Record the Draco PF and VF Tx/Rx hardware testing in the burst patch.
- Convert a positive RSS hash configuration ACK status to -EIO,
  matching the Rx VLAN parse request.

Changes in v6:
- Rebase on dpdk-next-net for-main with the Leonis mailbox leak fix,
  mailbox table readback, and Rx startup tail encoding. Use the
  upstream mailbox write and delay sequence in the shared HW layer.
- Use the same Tx and Rx doorbell writes for Draco and Leonis, and
  skip the Tx doorbell when a burst queues no packets.
- Log ACK payload length mismatches at debug level.
- Share the SNIC hardware and resource layers between Leonis and Draco,
  with optional BDF capture and product-specific xstats tables.
- Drop the unused standalone Draco PF branch from dispatch setup.
  Draco PFs and VFs send resource management requests to their
  managing kernel PF.
- Document compatibility with legacy Leonis GET_VSI_ID handling.
- Add compile-time size checks for the Draco extension headers and
  document the sampling interval required by the narrow xstats counters.
- Wait for the Rx VLAN parse ACK and restore kernel network mode if
  configuring the Draco Rx extension header, VLAN strip, or queues fails.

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

Dimon Zhao (12):
  net/nbl: publish producer index in doorbells
  net/nbl: prepare common interfaces for draco
  net/nbl: share SNIC HW layer with draco
  net/nbl: add draco channel layer
  net/nbl: share resource layer with draco
  net/nbl: add draco dispatch layer
  net/nbl: add draco device layer
  net/nbl: support draco queue setup and release
  net/nbl: support draco Tx and Rx burst
  net/nbl: support draco stats and xstats
  net/nbl: support draco hardware VLAN offload
  doc: update nbl driver guide for draco

 doc/guides/nics/nbl.rst                       |   8 +
 doc/guides/rel_notes/release_27_03.rst        |   6 +
 drivers/net/nbl/meson.build                   |   3 +-
 drivers/net/nbl/nbl_core.c                    |  27 +-
 drivers/net/nbl/nbl_core.h                    |  10 +
 drivers/net/nbl/nbl_dev/nbl_dev.c             | 346 ++++++++++++++----
 drivers/net/nbl/nbl_dev/nbl_dev.h             |  15 +-
 drivers/net/nbl/nbl_dispatch.c                | 185 +++++++---
 drivers/net/nbl/nbl_dispatch.h                |   4 +-
 drivers/net/nbl/nbl_ethdev.c                  |   9 +
 drivers/net/nbl/nbl_hw/nbl_channel.c          | 126 ++++---
 drivers/net/nbl/nbl_hw/nbl_channel.h          |  53 ++-
 drivers/net/nbl/nbl_hw/nbl_hw.h               |   6 +-
 .../nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.c | 254 -------------
 .../nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.h |  10 -
 .../nbl_hw_leonis_snic.c => nbl_hw_snic.c}    | 100 ++---
 .../nbl_hw_leonis_snic.h => nbl_hw_snic.h}    |  20 +-
 drivers/net/nbl/nbl_hw/nbl_resource.c         | 323 ++++++++++++++++
 drivers/net/nbl/nbl_hw/nbl_resource.h         |  84 ++++-
 drivers/net/nbl/nbl_hw/nbl_txrx.c             |  79 +++-
 drivers/net/nbl/nbl_include/nbl_def_channel.h |  21 +-
 .../net/nbl/nbl_include/nbl_def_dispatch.h    |   7 +-
 drivers/net/nbl/nbl_include/nbl_def_hw.h      |   7 +-
 .../net/nbl/nbl_include/nbl_def_resource.h    |  11 +-
 drivers/net/nbl/nbl_include/nbl_include.h     |  15 +
 25 files changed, 1184 insertions(+), 545 deletions(-)
 delete mode 100644 drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.c
 delete mode 100644 drivers/net/nbl/nbl_hw/nbl_hw_leonis/nbl_res_leonis.h
 rename drivers/net/nbl/nbl_hw/{nbl_hw_leonis/nbl_hw_leonis_snic.c => nbl_hw_snic.c} (72%)
 rename drivers/net/nbl/nbl_hw/{nbl_hw_leonis/nbl_hw_leonis_snic.h => nbl_hw_snic.h} (72%)


base-commit: 6bdb532d134a8b2e6795b25c7501a74ca1b87392
-- 
2.53.0


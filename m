Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32AC9606A327
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=J3G3g3r7
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8A95540E42;
	Thu, 10 Dec 2026 13:29:54 +0100 (CET)
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
 by mails.dpdk.org (Postfix) with ESMTPS id 8E020402B3
 for <dev@dpdk.org>; Thu, 10 Dec 2026 13:29:50 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by inva130.nxp.com (Postfix) with ESMTP id 58A0A60000B3;
 Thu, 10 Dec 2026 13:29:50 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H4RBwoyrpgEa; Thu, 10 Dec 2026 13:29:46 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com
 (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
 by inva130.nxp.com (Postfix) with ESMTP id B2DA660000B1;
 Thu, 10 Dec 2026 13:29:46 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com B2DA660000B1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
 s=nselector2; t=1796905786;
 bh=4xqs2SxO7Ca1qdsyt5y9pSrICt2h9rCuczvvd0+duDg=;
 h=From:To:Cc:Subject:Date:From;
 b=J3G3g3r7zZBBW5NzzIzTeLMuvwkZRJ7Ny4yL4wXHC9OVWFP9L8d/9BOl6cMaq31R0
 K64SItkCKg8Wp84CD6xnOaouNwg37Xzugjk0a9uDwY9GDuARjAp/18li0HBjPdCJwK
 SsOs09Y/VOa/4tSpDwO0MTIrphQwX8Ps5TZjwBA9RkmR2c8EBasKEvPU+WkQ9vM7v8
 C3WS4dZGyiUrLXKmVs3ks9aX0OZlwtZOaHPEp/NMikj/NMSUH2JAXz0Sbc3U9tMH+f
 yVKJ+Nnd6vyLjdMxYH/vUfXKInhFedV+EW1ccez9R/oC3xqGmgp3dGLu7XQB2ZCSQP
 1DLpOoT+y5EHA==
Received: from lsv031405.swis.in-blr01.nxp.com
 (lsv031405.swis.in-blr01.nxp.com [92.120.147.93])
 by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id DB43518000B6;
 Thu, 10 Dec 2026 20:29:45 +0800 (+08)
From: Prashant Gupta <prashant.gupta_3@nxp.com>
To: stephen@networkplumber.org,
	dev@dpdk.org
Cc: jun.yang@nxp.com
Subject: [PATCH 00/60] DPAA2 and FSLMC driver improvements
Date: Thu, 10 Dec 2026 17:58:41 +0530
Message-ID: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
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

This series contains DPAA2 and FSLMC driver updates for the 27.03
development cycle.

The series refactors common DPAA2 infrastructure across the FSLMC bus
and drivers, consolidating device information management, devargs
handling, queue allocation, DPIO management, and DPRTC services.
Several components are updated to share common implementations and
reduce duplicated code.

The Ethernet PMD gains support for per-traffic-class mempools,
improved parser handling, configurable RSS hash reporting, runtime PTP
timestamping support, Rx/Tx path optimizations, congestion-management
enhancements, and multiple correctness fixes.

The Eventdev driver receives significant updates, including DPCI-based
event injection, dedicated event portal support, event scheduling
enhancements, queue ownership tracking, interrupt handling
improvements, and selftest updates.

Additional updates include table-driven devargs parsing in SEC and
QDMA drivers, DPIO interrupt handling improvements using EAL epoll,
documentation updates, and release notes for the new functionality.

The full patch list follows.

Jun Yang (60):
  bus/fslmc: move control device lifecycle into bus
  drivers: centralize DPAA2 MC and SoC information
  drivers: use per-DPIO enqueue and pull limits
  bus/fslmc: unify name parsing and support type-level devargs
  net/dpaa2: support mempools per Rx traffic class
  net/dpaa2: select a per-device Tx SG pool at start
  drivers: detect DPAA2 soft-parser support at bus scan
  drivers: share DPAA2 minimum Rx buffer offset
  net/dpaa2: consolidate parser annotations and diagnostics
  drivers: centralize DPAA2 devargs and ordering
  net/dpaa2: replace shared ethdev back-pointer with port ID
  net/dpaa2: make Rx RSS hash reporting configurable
  net/dpaa2: fix VLAN metadata decoding for scattered packets
  net/dpaa2: rework Rx packet type decoding
  net/dpaa2: fix flow item allocation for END terminator
  net/dpaa2: fix annotation fast-path eligibility checks
  crypto/dpaa2_sec: use table-driven devargs parsing
  dma/dpaa2: use table-driven devargs parsing
  mempool/dpaa2: reset mbuf state on buffer acquisition
  drivers: move DPNI endpoint lookup to DPAA2 PMD
  net/dpaa2: remove software Tx VLAN insertion
  drivers: provide shared FSLMC DPRTC services
  drivers: unify DPAA2 queue allocation and cleanup
  net/dpaa2: align Tx queues and TM with channel topology
  drivers: batch DQRR consumption with per-DPIO control
  drivers: derive DPAA2 event port depths from portal rings
  drivers: support FSLMC DPCI peers and dynamic queues
  event/dpaa2: use DPCI peers for event injection
  bus/fslmc: add alloc/free DPIO API for non-affine portals
  drivers: pass DPIO context to DPAA2 event callbacks
  net/dpaa2: fix annotation prefetch in event callbacks
  drivers: track DCA ownership in DPAA2 mbuf metadata
  drivers: fix DPAA2 event priority mapping
  drivers: unify DPAA2 event dequeue contexts
  drivers: dedicate DPIO portals to DPAA2 event ports
  drivers: add optional DPAA2 event port serialization
  event/dpaa2: enforce single-link queue ownership
  drivers: track DPAA2 native event queue ownership
  drivers: coordinate DPAA2 event drain and Ethernet teardown
  event/dpaa2: honor configured dequeue timeout
  drivers: pool DPAA2 software events per Rx queue
  event/dpaa2: improve selftest accounting and error handling
  net/dpaa2: unify flow and Rx error dump helpers
  net/dpaa2: cache per-Rx-queue DPNI configuration
  net/dpaa2: share Rx congestion groups per traffic class
  drivers: add standalone DPAA2 DPCON Rx scheduler
  drivers: add push mode to DPAA2 Rx scheduler
  drivers: allow DPAA2 Rx interrupt registration before arming
  drivers: unify DPIO allocation and bound interrupt settings
  drivers: use EAL epoll for DPAA2 DPIO interrupts
  drivers: defer DPIO interrupts and bind DPAA2 event workers
  net/dpaa2: fix scatter-gather conversion in event Rx
  drivers: consolidate DPAA2 Rx dequeue paths
  drivers: support dedicated DPAA2 DPIOs per Rx queue
  net/dpaa2: share ordered Tx path and timestamp handling
  drivers: consolidate DPAA2 native event queue attach/detach
  drivers: manage DPAA2 ordered enqueue responses per queue
  drivers: separate DPAA2 software ordered events
  drivers: unify DPAA2 Tx confirmation handling
  drivers: support DPAA2 runtime PTP timestamping

 doc/guides/cryptodevs/dpaa2_sec.rst           |   16 +-
 doc/guides/dmadevs/dpaa2.rst                  |    7 +
 doc/guides/eventdevs/dpaa2.rst                |  303 +-
 doc/guides/nics/dpaa2.rst                     |  565 ++-
 doc/guides/nics/features/dpaa2.ini            |    1 -
 doc/guides/rel_notes/release_27_03.rst        |  103 +
 drivers/bus/fslmc/bus_fslmc_driver.h          |   68 +-
 drivers/bus/fslmc/fslmc_bus.c                 |  805 +++-
 drivers/bus/fslmc/fslmc_vfio.c                |  503 +-
 drivers/bus/fslmc/fslmc_vfio.h                |   53 +-
 drivers/bus/fslmc/mc/dpci.c                   |   37 +-
 drivers/{net/dpaa2 => bus/fslmc}/mc/dprtc.c   |    0
 drivers/bus/fslmc/mc/fsl_dpci.h               |   12 +-
 .../{net/dpaa2 => bus/fslmc}/mc/fsl_dprtc.h   |    0
 .../dpaa2 => bus/fslmc}/mc/fsl_dprtc_cmd.h    |    0
 drivers/bus/fslmc/meson.build                 |    4 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dpci.c      |  444 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dpcon.c     |   25 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.c      |  833 ++--
 drivers/bus/fslmc/portal/dpaa2_hw_dpio.h      |   98 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dprc.c      |   49 +-
 drivers/bus/fslmc/portal/dpaa2_hw_dprtc.c     |  170 +
 drivers/bus/fslmc/portal/dpaa2_hw_pvt.h       |  607 ++-
 drivers/bus/fslmc/private.h                   |   24 +-
 .../bus/fslmc/qbman/include/fsl_qbman_base.h  |    8 +-
 .../fslmc/qbman/include/fsl_qbman_portal.h    |   39 +-
 drivers/bus/fslmc/qbman/qbman_portal.c        |   95 +-
 drivers/bus/fslmc/qbman/qbman_portal.h        |    7 +-
 drivers/bus/fslmc/qbman/qbman_sys.h           |   11 +-
 drivers/common/dpaax/dpaax_devarg.h           |  131 +
 drivers/common/dpaax/dpaax_ptp.h              |  144 +-
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c   |  876 ++--
 drivers/crypto/dpaa2_sec/dpaa2_sec_event.h    |    9 +-
 drivers/crypto/dpaa2_sec/dpaa2_sec_priv.h     |   10 +-
 drivers/crypto/dpaa2_sec/dpaa2_sec_raw_dp.c   |    8 +-
 drivers/dma/dpaa2/dpaa2_qdma.c                |  131 +-
 drivers/dma/dpaa2/dpaa2_qdma.h                |   16 +-
 drivers/event/dpaa2/dpaa2_eventdev.c          | 2412 +++++++---
 drivers/event/dpaa2/dpaa2_eventdev.h          |   49 +-
 drivers/event/dpaa2/dpaa2_eventdev_selftest.c | 2493 ++++++++--
 drivers/event/dpaa2/dpaa2_scheduler.c         |  493 ++
 drivers/event/dpaa2/meson.build               |    3 +-
 drivers/mempool/dpaa2/dpaa2_hw_mempool.c      |   12 +-
 drivers/net/dpaa2/base/dpaa2_hw_dpni.c        |  106 +-
 drivers/net/dpaa2/base/dpaa2_hw_dpni_annot.h  |   22 +-
 drivers/net/dpaa2/dpaa2_ethdev.c              | 2546 +++++++----
 drivers/net/dpaa2/dpaa2_ethdev.h              |  498 +-
 drivers/net/dpaa2/dpaa2_flow.c                |  168 +-
 drivers/net/dpaa2/dpaa2_parse_dump.h          |  707 +--
 drivers/net/dpaa2/dpaa2_parser_decode.h       |  504 +++
 drivers/net/dpaa2/dpaa2_pmd_logs.h            |   47 +-
 drivers/net/dpaa2/dpaa2_ptp.c                 |  299 +-
 drivers/net/dpaa2/dpaa2_recycle.c             |   30 +-
 drivers/net/dpaa2/dpaa2_rxtx.c                | 4032 ++++++++++-------
 drivers/net/dpaa2/dpaa2_sparser.c             |  137 -
 drivers/net/dpaa2/dpaa2_sparser.h             |  202 -
 drivers/net/dpaa2/dpaa2_tm.c                  |  183 +-
 drivers/net/dpaa2/mc/fsl_dpni.h               |    2 +-
 drivers/net/dpaa2/meson.build                 |    4 +-
 drivers/net/dpaa2/rte_pmd_dpaa2.h             |  147 +-
 drivers/raw/dpaa2_cmdif/dpaa2_cmdif.c         |   12 +-
 61 files changed, 14933 insertions(+), 6387 deletions(-)
 rename drivers/{net/dpaa2 => bus/fslmc}/mc/dprtc.c (100%)
 rename drivers/{net/dpaa2 => bus/fslmc}/mc/fsl_dprtc.h (100%)
 rename drivers/{net/dpaa2 => bus/fslmc}/mc/fsl_dprtc_cmd.h (100%)
 create mode 100644 drivers/bus/fslmc/portal/dpaa2_hw_dprtc.c
 create mode 100644 drivers/common/dpaax/dpaax_devarg.h
 create mode 100644 drivers/event/dpaa2/dpaa2_scheduler.c
 create mode 100644 drivers/net/dpaa2/dpaa2_parser_decode.h
 delete mode 100644 drivers/net/dpaa2/dpaa2_sparser.c
 delete mode 100644 drivers/net/dpaa2/dpaa2_sparser.h

-- 
2.43.0


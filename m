Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD92606A330
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=V9fywVHx
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1E69A4026D;
	Wed,  9 Dec 2026 00:03:54 +0100 (CET)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com
 [209.85.214.180])
 by mails.dpdk.org (Postfix) with ESMTPS id 82EFB4021E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:03:52 +0100 (CET)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f0414c1062so2327395ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771031;
 x=1797375831; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wZ22BAL86W5xdcJKkXEqQO/FZcigRZ9yJqviIyMekD8=;
 b=V9fywVHxZ+Tzl2TCGuO3CTr9/FnPFknSUX1TJSRVO3LK3jgICI75JhjAlplQcKJ2Pt
 DhAgfhgi574OLAn5T+8Vmh1KwBlY8JXPLxkewMx0hPkxgA5oikzWsjK4zewH3xPKp4VL
 yCx+jQrqusDyICnihiWhsEdEOG+laxTpwhApPSqBxFfvrzs4hho2xyryaiIUTV0aY92a
 Tr1C6jgWMfGs5i43wMJlAB6jytLG8vCyPi7jiChx8bRVHIhnKI78a2dgBCppAPNXYUIP
 42V+tmzSS0xHsnzj0cDUFTwZDdK9/fU6z3GxVwP46A0WU5G42P/L497HA85IJE20ISEM
 aNEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771031; x=1797375831;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wZ22BAL86W5xdcJKkXEqQO/FZcigRZ9yJqviIyMekD8=;
 b=nGHVGjb0wgWWwMAr+gf8UibYzTM14REbHVye+rHCKSvWobkyZAuN/vjdEPR1S7ObC+
 S58nUDZgJK3bPNrrtjKmZ8xWIGxbOChU3vqhZJ9WCPjCYD/1BxBi4RTH/5i3SMWqHMf4
 Gj5Ea1KtGQut0EQgo0BSbn9L1b1oPgvcYKj1cJSqvNaqo76m1v7cWLv5rDY3Av1LCIk+
 o7A7j9GsN5NcqaGO/pxN0gT8lAsxi3fI+snnrll+xENhLZwDfX82Te54Hs/pS18qNZkk
 ZhAHInlVbAUSQYnAXB4xc1stDYVK5vGHHbhftwiihpsjOpLPyajvKipkYXBP2XkE2JBN
 f/EA==
X-Gm-Message-State: AB4q+uGziHMmcnMPrPqKlt3sLBOrn4nRuGX5FhjXgDFQ41Jzzpv94gnn
 hY8rBayfJGTqD09hbzIFGYj2s/84098FCqYjPNCq6adlfKGsMX30RlQx9pDdAnsypFeKheSy3xu
 2DBGfVaM=
X-Gm-Gg: AZFdTZciaP5AxeJRMYrq/c4Ren1vkCh2pBoa8htgBxriLpQyjIDhRjM3tGGFCdN8P7z
 DKGYEcTqQTouC8IExMyfuFB2KZyDH4fCyGCJJGRAWV77asxAeceIgM9wKzp/CFMGTeTkFhDpkfQ
 lWbzoJd6KeXXpQj964wksLjXGGjOT0ayICz38HPlVak7HJPrn5GNRU2XRp7Y+DVdlhudwMkUoei
 Q/vtkgSxIgT5atgOYc6yvyOWZJQLQ5XBQAbH/DexsS0aM0Ja79TowXUd7etFdS88I0DRd7+iHRm
 opMOI1k8/diQCn41FjUimz2SHSxnlPJolQPSHioEfTmrphtueNZfXAPTuDCEtzW9wldoyAH+HwT
 jOAyVwrxXrVMHU660F/M3t+aepzU0FzlbmDlFnBNgJO20h+L/rv6e7U0jyeySsyV5n3Ds6aPW9L
 7KfXx4Fn68znvZaSOwgNgyfjLi8xADSU1qzy2rQBumdwBCPA5iVE1+pED53CxZ/SrLEJ1M4JcT+
 h5NpaaIeRox6WqtgHEi6Wqx+2eX3QRld/xfWDAWJkc7wOm1Fk2INfVySAIzQ/v6NUDjVf0WyWv2
 lvv0vSvgtauKp082xeFWiTbvl/Mewzfk4FFOzvaBozLYj5+at5uECqmyy3o24/Ki44IW
X-Received: by 2002:a17:903:2c5:b0:2ed:ff4a:6d21 with SMTP id
 d9443c01a7336-2f42c56b4c0mr6248645ad.73.1796771030364; 
 Tue, 08 Dec 2026 15:03:50 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.03.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:03:49 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v6 00/68] kvargs: add numeric conversion helpers and use them
Date: Tue,  8 Dec 2026 15:01:44 -0800
Message-ID: <20261208230338.1352062-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261028141750.310963-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Converting a string to a number correctly takes more care than it
looks, and almost every driver that parses a numeric device argument
gets some part of it wrong. The same handful of mistakes recur: atoi()
cannot report a bad value, errno is checked without being cleared
first, the end pointer is ignored so trailing garbage is accepted, the
result is stored into a narrower field before it is range checked,
strtoul() is used for an unsigned target so a leading minus wraps
around, or base 0 turns a leading zero into octal.

Two examples. net/hns3 reads a capability mask with neither check:

	val = strtoull(value, NULL, HNS3_CONVERT_TO_HEXADECIMAL);
	*(uint64_t *)extra_args = val;

so dev_caps_mask=junk is silently zero, and dev_caps_mask=-1 wraps
around and enables every capability.

net/vhost has one handler that stores through a uint16_t pointer:

	uint16_t *n = extra_args;
	*n = (uint16_t)strtoul(value, NULL, 0);

but registers it for eight arguments, seven of which are an int, so
parsing those writes two bytes of a four byte field and leaves the
rest whatever it was.

A survey of the tree found about fifteen separate implementations of
"parse an unsigned integer devarg", two of them exported from lib/ and
byte for byte identical to each other.

The fix is to write it once. This series adds range checked converters
and ready made rte_kvargs_process() handlers to librte_kvargs, then
converts the drivers to use them.

Library (patches 9 to 11, 66)
-----------------------------

  rte_kvargs_to_uint/to_int/to_hex     convert with an explicit range

  rte_kvargs_handle_u8/u16/u32/u64     store into a typed variable
  rte_kvargs_handle_i8/i16/i32/i64
  rte_kvargs_handle_uint/int/long/ulong/size

  rte_kvargs_handle_bool               1/y/yes/on/true and negatives,
                                       bare key means true
  rte_kvargs_handle_socket_id          -1 (SOCKET_ID_ANY) through
                                       RTE_MAX_NUMA_NODES - 1
  rte_kvargs_handle_hex32/hex64        bare hex mask, 0x optional
  rte_kvargs_handle_urange/irange      caller supplied bounds

A value is decimal, or hexadecimal with a 0x prefix. No octal, no
negative for an unsigned type, no trailing garbage, and the whole
string must be a number. The target is written only on success, so a
default set before the call survives a missing key and a rejected
value alike. The handlers log the key, the value and the expected
range on failure. Unit tests cover all of them.

The new APIs are experimental for 27.03.

The rest of the series
----------------------

Patches 1 to 7 are the existing bugs, separated out and marked for
stable so the backport needs none of the helper work. Patch 8 changes
rte_eth_from_rings() to take a signed numa node, which it needs to
hold SOCKET_ID_ANY.

Patch 12 fixes the EAL -m, -n and -r options, which use atoi().

Patches 13 to 65 and 67 to 68 convert 47 drivers, deleting 65 local
handlers. The conversions carry no Fixes: tags: where one would have
removed a real bug, that part was split out into patches 1 to 7
instead, leaving the conversion a plain cleanup.

Not everything converts. A driver that parses a list, or does more
with the value than store it, keeps its own handler.

Behaviour changes
-----------------

  - malformed, out of range and wrapped values now fail probe with a
    message instead of being silently misread
  - a leading zero is decimal, not octal
  - boolean arguments accept on/off/yes/no/true/false and reject
    anything else, including numbers other than 0 and 1
  - socket IDs are checked at both ends; some drivers accepted
    RTE_MAX_NUMA_NODES or a negative value
  - arguments documented as a bare hex mask keep their syntax

Changelog
---------

v6:
  - baseband/null: reject an empty socket_id value, which strtol() took
    as socket 0 (Bruce Richardson). Fixed in patch 4 rather than left to
    the later conversion, since that patch is the one going to stable
  - doc: state the accepted numeric formats in the devargs programmer's
    guide; they were only in the commit messages before
  - picked up Acked-by from Chengwen Feng

v5:
  - add abi exception for rte_ring_init(). The function doesn't change in
    effect but abi checker warns about it.

v4:
  - rebased on 27.03; the new symbols are experimental for 27.03 and the
    release notes moved off 26.11
  - split the type fixes out of the driver conversions. Where a
    conversion also fixed a store through a pointer wider than the
    field, that part is now its own patch at the front of the series
    with Fixes: and Cc: stable, so it can be backported without any of
    the helper work (patches 3 to 7)
  - moved the two propagate-error fixes to the front for the same
    reason (patches 1 and 2)
  - added the range handlers, rte_kvargs_handle_urange() and
    rte_kvargs_handle_irange(), suggested in review
  - net/txgbe: keep txgbe_parse_devargs() after
    txgbe_init_shared_code(), which it needs for the MAC type, and
    restore the ffe_pre2 and bp_capa arguments which the conversion had
    dropped
  - net/af_packet: ignore_outgoing is a bool, not an unsigned int
  - net/enetc: convert the nc and vf_link_legacy arguments too
  - net/sfc: drop sfc_kvarg_bool_handler(), which has no callers
  - release notes are one short entry, with the handler list in
    doc/guides/prog_guide/devargs.rst rather than the notes
  - dropped the Fixes: tags whose bugs had already been fixed in the
    driver trees
  - net/ring: added a libabigail exception for the rte_eth_from_rings()
    signedness change, which the ABI checker flags but which is not a
    binary change

Stephen Hemminger (68):
  net/i40e: propagate VF queue number parse errors
  net/bnxt: propagate devargs parsing errors
  net/vhost: fix devargs parsing into wrong width
  baseband/null: fix socket ID parsing into wrong width
  net/octeontx: fix port count parsing into wrong width
  ml/cnxk: fix max queue pairs parsing into wrong width
  baseband/la12xx: fix devargs parsing into wrong width
  net/ring: make NUMA node signed
  kvargs: add numeric conversion helpers
  kvargs: add a socket ID handler
  kvargs: add hexadecimal conversion helpers
  eal: validate memory size arguments
  net/null: use kvargs numeric helpers
  net/vhost: use kvargs numeric helpers
  vdpa/ifc: use kvargs numeric helpers
  net/softnic: use kvargs numeric helpers
  dma/skeleton: use kvargs numeric helpers
  raw/skeleton: use kvargs numeric helpers
  baseband/null: use kvargs numeric helpers
  net/memif: use kvargs numeric helpers
  net/af_packet: use kvargs numeric helpers
  net/pcap: use kvargs numeric helpers
  net/ring: use kvargs numeric helpers
  net/af_xdp: use kvargs numeric helpers
  net/ark: use kvargs numeric helpers
  net/failsafe: use kvargs numeric helpers
  net/virtio: use kvargs numeric helpers
  net/bonding: use kvargs numeric helpers
  net/ena: use kvargs numeric helpers
  net/netvsc: use kvargs numeric helpers
  net/ice: use kvargs numeric helpers
  net/iavf: use kvargs numeric helpers
  net/i40e: use kvargs numeric helpers
  net/idpf: use kvargs numeric helpers
  net/cpfl: use kvargs numeric helpers
  net/ixgbe: use kvargs numeric helpers
  net/txgbe: use kvargs numeric helpers
  net/octeontx: use kvargs numeric helpers
  net/octeon_ep: use kvargs numeric helpers
  net/qede: use kvargs numeric helpers
  net/nfb: use kvargs numeric helpers
  net/thunderx: use kvargs numeric helpers
  net/cnxk: use kvargs numeric helpers
  net/xsc: use kvargs numeric helpers
  net/hns3: use kvargs numeric helpers
  net/enetc: use kvargs numeric helpers
  event/dlb2: use kvargs numeric helpers
  net/nfp: use kvargs numeric helpers
  drivers/crypto: use kvargs numeric helpers
  event/sw: use kvargs numeric helpers
  net/bnxt: use kvargs numeric helpers
  net/mlx4: use kvargs numeric helpers
  net/sfc: use kvargs numeric helpers
  crypto/mvsam: use kvargs numeric helpers
  ml/cnxk: use kvargs numeric helpers in cn10k
  ml/cnxk: use kvargs numeric helpers in mvtvm
  event/opdl: use kvargs numeric helpers
  mempool/cnxk: use kvargs numeric helpers
  event/octeontx: use kvargs numeric helpers
  baseband/turbo_sw: use kvargs numeric helpers
  baseband/la12xx: use kvargs numeric helpers
  dma/hisi_acc: use kvargs numeric helpers
  crypto/virtio: use kvargs numeric helpers
  net/hns3: use kvargs hex helper for capability mask
  net/cxgbe: use kvargs numeric helpers
  kvargs: add range conversion handlers
  event/sw: use kvargs range handlers
  net/cnxk: use kvargs range handlers

 app/test/test_kvargs.c                        | 340 ++++++++++
 devtools/libabigail.abignore                  |   6 +
 doc/guides/eventdevs/dlb2.rst                 |  11 +-
 doc/guides/nics/null.rst                      |   2 +-
 doc/guides/prog_guide/devargs.rst             |  43 ++
 doc/guides/rel_notes/release_27_03.rst        |  16 +
 drivers/baseband/la12xx/bbdev_la12xx.c        |  60 +-
 drivers/baseband/null/bbdev_null.c            |  29 +-
 .../baseband/turbo_sw/bbdev_turbo_software.c  |  29 +-
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c   |  15 +-
 drivers/crypto/dpaa_sec/dpaa_sec.c            |  17 +-
 drivers/crypto/mvsam/rte_mrvl_pmd.c           |  22 +-
 drivers/crypto/virtio/virtio_user_cryptodev.c |  21 +-
 drivers/dma/hisi_acc/hisi_acc_dmadev.c        |   5 +-
 drivers/dma/skeleton/skeleton_dmadev.c        |  23 +-
 drivers/event/dlb2/dlb2.c                     | 127 +---
 drivers/event/octeontx/ssovf_evdev.c          |  25 +-
 drivers/event/opdl/opdl_evdev.c               |  49 +-
 drivers/event/sw/sw_evdev.c                   | 107 +---
 drivers/mempool/cnxk/cnxk_mempool.c           |  37 +-
 drivers/ml/cnxk/cn10k_ml_dev.c                |  74 +--
 drivers/ml/cnxk/cn10k_ml_dev.h                |   8 +-
 drivers/ml/cnxk/cn10k_ml_ops.c                |   2 +-
 drivers/ml/cnxk/mvtvm_ml_dev.c                |  47 +-
 drivers/ml/cnxk/mvtvm_ml_dev.h                |   2 +-
 drivers/net/af_packet/rte_eth_af_packet.c     |  81 +--
 drivers/net/af_xdp/rte_eth_af_xdp.c           | 431 ++++++-------
 drivers/net/ark/ark_ethdev.c                  |   4 +-
 drivers/net/bnxt/bnxt_ethdev.c                | 153 ++---
 drivers/net/bonding/eth_bond_private.h        |   8 -
 drivers/net/bonding/rte_eth_bond_args.c       |  71 +-
 drivers/net/bonding/rte_eth_bond_pmd.c        |   8 +-
 drivers/net/cnxk/cnxk_ethdev_devargs.c        | 353 +++-------
 drivers/net/cxgbe/cxgbe_main.c                |  44 +-
 drivers/net/ena/ena_ethdev.c                  |  45 +-
 drivers/net/enetc/enetc4_ethdev.c             |  13 +-
 drivers/net/enetc/enetc4_vf.c                 |  70 +-
 drivers/net/failsafe/failsafe_args.c          |  20 +-
 drivers/net/hns3/hns3_common.c                |  23 +-
 drivers/net/hns3/hns3_common.h                |   3 -
 drivers/net/intel/cpfl/cpfl_ethdev.c          |  26 +-
 drivers/net/intel/i40e/i40e_ethdev.c          |  57 +-
 drivers/net/intel/iavf/iavf.h                 |   6 +-
 drivers/net/intel/iavf/iavf_ethdev.c          |  55 +-
 drivers/net/intel/ice/ice_ethdev.c            | 112 +---
 drivers/net/intel/idpf/idpf_ethdev.c          |  26 +-
 drivers/net/intel/ixgbe/ixgbe_ethdev.c        |  40 +-
 drivers/net/intel/ixgbe/ixgbe_ethdev.h        |   4 +-
 drivers/net/memif/rte_eth_memif.c             |  73 +--
 drivers/net/mlx4/mlx4.c                       |  33 +-
 drivers/net/netvsc/hn_ethdev.c                |   6 +-
 drivers/net/nfb/nfb_ethdev.c                  |  13 +-
 drivers/net/nfp/nfp_ethdev.c                  |  36 +-
 drivers/net/null/rte_eth_null.c               |  78 +--
 drivers/net/octeon_ep/otx_ep_ethdev.c         |  25 +-
 drivers/net/octeontx/octeontx_ethdev.c        |  18 +-
 drivers/net/pcap/pcap_ethdev.c                |  51 +-
 drivers/net/qede/qede_ethdev.c                |  55 +-
 drivers/net/ring/rte_eth_ring.c               |  59 +-
 drivers/net/ring/rte_eth_ring.h               |  11 +-
 drivers/net/sfc/sfc.c                         |   2 +-
 drivers/net/sfc/sfc_kvargs.c                  |  59 --
 drivers/net/sfc/sfc_kvargs.h                  |   4 -
 drivers/net/sfc/sfc_port.c                    |   2 +-
 drivers/net/softnic/rte_eth_softnic.c         |  30 +-
 .../net/softnic/rte_eth_softnic_internals.h   |   3 +-
 drivers/net/thunderx/nicvf_ethdev.c           |  13 +-
 drivers/net/txgbe/txgbe_ethdev.c              | 105 ++-
 drivers/net/vhost/rte_eth_vhost.c             |  69 +-
 drivers/net/virtio/virtio_ethdev.c            |  36 +-
 drivers/net/virtio/virtio_user_ethdev.c       |  59 +-
 drivers/net/xsc/xsc_dev.c                     |  50 +-
 drivers/raw/skeleton/skeleton_rawdev.c        |  20 +-
 drivers/vdpa/ifc/ifcvf_vdpa.c                 |  24 +-
 lib/eal/common/eal_common_options.c           |  27 +-
 lib/kvargs/rte_kvargs.c                       | 604 ++++++++++++++++++
 lib/kvargs/rte_kvargs.h                       | 314 +++++++++
 77 files changed, 2393 insertions(+), 2256 deletions(-)

-- 
2.53.0


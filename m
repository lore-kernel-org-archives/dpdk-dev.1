Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A67606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F+OuttmG
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 341274026C;
	Sat,  5 Dec 2026 21:52:27 +0100 (CET)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by mails.dpdk.org (Postfix) with ESMTPS id EEA3E4025A
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:25 +0100 (CET)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b40f4d4b5dso1042521a91.1
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503944;
 x=1797108744; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zA8wtjv5FqeTDu6WkEPpz+uoVBOYTNBZqW+Q+B7wbtQ=;
 b=F+OuttmG/ZzYWtT1s67OZnZFWq0GrFxushL0z6H2l69Q76g8hRkAYHEzUuTWpv7gYP
 rdnMefQk8W2hLW/KUe6QXWcfrsFpqpHeNeyG6PQxqJjiiliV9DpcM87W/avhG+9aqXeA
 wVncSocf+tq1MfhT5YwUxA8BkTJ5Pws+fz3qlSZs+03SSkotOKktD2Bw8W1H7PmeK4WA
 mf56bNrwk17DOmVBv8nlLkX2vmvJqw0g417gxyakeo7/kGbSfaGEPJ9/jE0g8T7guhwn
 U6iioL87QO2waGFRFD4G0s3GgqIVbZxCTkyDqKdBAFJfHJq4P0ZwvdiJg61Q7cIn3QDO
 u8xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503944; x=1797108744;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zA8wtjv5FqeTDu6WkEPpz+uoVBOYTNBZqW+Q+B7wbtQ=;
 b=DtSRoHrl4urznLLk/SQlYlI/9j4bTv8lDvvbL3FJSG0eXBLLY0LPyLAEh4gqXWN8w/
 o6tA91395aktKbyPZEgbziia/IOQIMqDPt5x1/aHBg1epJhD2OEFmRi3mX5ZcIM1pp9C
 bAXDKK2bk9tQ8Fy5JbbzwwqhbmZcB/f/oRq/hwniuoglbGL+vAuEpt4DWiMx7GKdUMZ0
 LZ2GTxo69k47AVwBHOATzGO2hL8JCfDIR4Q3gnLExYNB51f83fYtXz9NWkfhhn41jwNl
 YD5Ri2Yf1Tdq6Yc1ZOoGXW3rMSpoNpK6E0AjuoGh+XURJKRCxWCUDWZJ2dA1b+bdKHWl
 Xa9Q==
X-Gm-Message-State: AB4q+uEHJG9isGZUMkM7a9WshKvBiUN91HYKl5sfhLm5D9+zNO7PR8DF
 uFyBYpz8ON/y/Yd/NJteZrPycCq8q0uepEcAP7xvwo9LOljbuHr1/O/FkgaPGtROdJzBDq5cDlo
 2fp1EJoU=
X-Gm-Gg: AZFdTZei2PB+TMPRWv1WI379RP87ZKtxo3shdh9XXWdAZmlSt2s6gkQZsIewpVxfIIK
 W+txo1J+qDRlgEHh5k9GjKXXMqDLG7zOHX4BiF405Iu6zT13VVYXkia4GNVaAPWd9ToVvMS9JfS
 Dd/m4uUDiLKyYi29X51jK6M/NLoyi9H8J8mASzmpUCkpSLyojQCEfgPiXTe/uzrdtvVBFucFI+d
 WwfzD7NDvBbFW0orKKC7Nf9b8XBIwWMoPfR0VsFDlqgwch2pe1Bumah9WfIeoWwaKge+zraQZWB
 44RlGQ0Jvd5zv5qdxtK5WG2kDd6LiSQAiaAyzzYa16MbU4/IHyFY2IJQAkXYcfj1/IxgE9Ip80+
 1DDEo0nfsj+2JGGiJHeXgl3ByK0ANTfFzfAOlfnDT+feoF8mgUWBj23Sovf6qROQhRBYAB74EzF
 5hVFH5dGsH6jsAxgM0sO4qP2wv/5aFWXRhgtxE3w9lgOhxUbDqxzrQsstUKOBxijC/pv7htWBEv
 ecQrTIEZ7RKWbuuYbBFK79qZGi9oxIti9ngJ+l1Cw5G0kVce8QxYwsK8BnNeLbJfZX2H2B/Yh0H
 7Boj6MvVlpQhn8JjRnznxO9nGVMu1v3K8Vrd9cjkGjht1e+NhqkiCgZIADVyEbGLUM7E
X-Received: by 2002:a17:90b:5688:b0:3b5:b5f3:52fa with SMTP id
 98e67ed59e1d1-3b5e061c059mr5853726a91.10.1796503943897; 
 Sat, 05 Dec 2026 12:52:23 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:23 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v5 00/68] kvargs: add numeric conversion helpers and use them
Date: Sat,  5 Dec 2026 12:49:31 -0800
Message-ID: <20261205205221.1131118-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260914054912.755403-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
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

Almost every driver parses numeric device arguments with its own
code, and most get some part of it wrong: atoi() does not detect
invalid input, errno is checked without being cleared, the end
pointer is ignored, the value is truncated before it is range
checked, or base 0 turns a leading zero into octal.

This series adds range checked converters and ready made
rte_kvargs_process() handlers to librte_kvargs, then converts the drivers.

Fixes (patches 1 to 7)
----------------------

These stand alone and are marked for stable. They are first so the
backport does not need any of the rest of the series.

Patches 1 and 2 discarded an rte_kvargs_process() result, so a bad
devarg was silently ignored. Patches 3 to 7 parsed a value through a
pointer wider than the field it was stored in, which wrote past the
field and in la12xx and mvtvm corrupted the neighbouring member. Each
only corrects the width the existing handler stores through; the switch
to a helper comes later, in that driver's conversion patch.

Patch 8 is a prerequisite: rte_eth_from_rings() took an unsigned numa
node, which cannot hold SOCKET_ID_ANY. The parameter becomes int.

Library (patches 9 to 11)
-------------------------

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

Values are decimal or 0x hexadecimal, no octal, no negative value for
an unsigned type, no trailing garbage.
The handlers log key, value, and expected range on failure.
Unit tests cover all of them.

The new api's are marked experimental for 27.03.

EAL (patch 12)
--------------

The -m, -n and -r options use atoi(), so "-m foo" is taken as zero and
"-n 4x" as four, and the -m value is scaled by 1024 * 1024 with no
overflow check. These use rte_kvargs_to_uint() instead.

Drivers (patches 13 to 65)
--------------------------

52 drivers converted. Local handlers that only did a range checked
store are deleted, 42 of them.

The af_xdp conversion (patch 24) goes further than the rest.
With some changes to types, like queue and indexes converted
to uint16_t, the local handlers can be replaced by helpers.
Likewise boolean flags can be bool instead of int.

The conversions carry no Fixes: tags. Where a conversion removed a
real bug, that part was split out into one of patches 3 to 7, so the
fix can go to stable on its own and the conversion here is a plain
cleanup over already correct code.

There are some cases not covered easily by kvargs helpers, where the
driver parses a list, or does more with the value than store it.

Range handlers (patches 66 to 68)
---------------------------------

An argument whose range is narrower than its type still needed a local
handler, about 25 of them, and 22 of those rejected a bad value without
logging anything. The new handlers take the bounds from the caller, so
these report like the typed ones do.

event/sw and net/cnxk are converted, 9 more handlers deleted.

Behaviour changes
-----------------

  - malformed, out of range and wrapped values now fail probe with a
    message instead of being silently misread
  - a leading zero is decimal, not octal
  - boolean arguments accept on/off/yes/no/true/false and reject
    anything else, including numbers other than 0 and 1
  - socket IDs are checked at both ends (dlb2 accepted
    RTE_MAX_NUMA_NODES, turbo_sw and bbdev_null accepted negatives)
  - the four bare hex masks (ice hw_debug_mask, hns3 dev_caps_mask,
    cxgbe filtermode/filtermask, ark Pkt_dir) keep their syntax

Changelog
---------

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

v2:
  - <fill in from the v2 posting>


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
 doc/guides/prog_guide/devargs.rst             |  36 ++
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
 77 files changed, 2386 insertions(+), 2256 deletions(-)

-- 
2.53.0


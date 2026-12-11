Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289D4606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZyPhW7dM
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 954C240E17;
	Fri, 11 Dec 2026 19:48:35 +0100 (CET)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 6277A40DDC
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:34 +0100 (CET)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8dfbecb6b2eso689692b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014913;
 x=1797619713; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6I9gAezH5O3c6oJWEkY2F2KDg120A7Hvlvz+/wJHuFc=;
 b=ZyPhW7dMHYp9Dg+7EwpmGSPHkwxsiRIe79YVr9Wh3BQRX3EKPMbdm54mexiuIwJct4
 AbRE77vyzZERob6jNcXAb6HxBZXngdUYFvf/tGcDOTbRby4F0Gu4vduMfsvZDGicFL+N
 q3Cmzehd+gNaMnPcpvQHcqQ0Mr08yyVph9ryk3eq0ToAKf4Chy1IFgRjBa3/iaoS1h6h
 Q8aNUPII+xAFuKHgm7OWiEYtXV3RmB6Xw2TpMy4kIp4mpnMMsbRiEj21LchKr+SEikFg
 /5ri8OJQoJlompfLfX6tEGFLxD5hEFNbobtHnPB8InA19XQdIWeTRqThSal3UsrEInE7
 UoaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014913; x=1797619713;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6I9gAezH5O3c6oJWEkY2F2KDg120A7Hvlvz+/wJHuFc=;
 b=hMHaZV7mZuQHES1cxKxi9CV1qGwJ2BqgOI8Lql5eCQyozSHry23+z5mJ0Yq4ReRhLU
 iCCV2B0unDVA2nTPIYh+9bM3xZOleHjq28fC8xRFCauBcBNaektnJBfwbgNWqfq9jfU9
 ioCMTX5dsbrmNKIQJz9YMLWu/UP0JejcgeGpc5TU/igYIHqWUohbNtZ/X2OsFLTjxvQq
 Aje2mIQTLdVBLZJIunY/DICu6554Nb4DBRgeMIii+r/Z37p/PhKQn4SyjVEBd/FzG15w
 0Skk5ZYHV7c/UkdYdiGHIrxPkfD4erKave4yFO9JrBVS6hYTvXWzrW131BeLMlcDlPJJ
 tDVA==
X-Gm-Message-State: AB4q+uEl8yQIbd0bvrxHahynhgKBOOz2xGsC6fRWuWcLnIosXqf4gOMR
 I0Iwg+ih9nsqflmze8INh4UnRucm8o5Y4Ter67lLtmkt9H3UYu/15EpQlzhIlK+7vOvMbz4IXPa
 gpiINms0=
X-Gm-Gg: AZFdTZeEFzkCfdCRx85tawnH/5app1UMIuab9894RRhO2ICEQOSRaTaT1p8BTNE9BZU
 RjvF+Bp8VDxvDNwOtPe4Nhm4CBujUp/YSLIi2L0Ev1Bi/fuV0mlrjgEE5Jz5bZ/mGoLn5a+OOGv
 sxxg6gvTjB4TA9Dsfef/kaKO5qqvnzJHBK2bl0HImi58fdOKHwKGebzedUZpL8n4IAQV1Of7S21
 rB4Ifm+39+0tFcaiYGtdb+XoY3gjO65aIfINLKUPw63m7l2bynximCrTno46MpNEqwRBIqglSDx
 S+kFnnvwlfGsKD1+kv5XnF7qQCpGqVY32QHTP7sqkLIbrMi1ELk4dzo2jsLgJEYXuoYkl6okQ1M
 iLn0cBSHZ2yFUYOLz4n0jlRN0IuH966AON87TsOxRKBeMdEXqtGwUyrvERjcPlOLLZwAQOh/yNC
 b0oXYIlo12UgcGj384TLgX7AK32ZnPmDpuzgFYcrfdEhjUOowQisvUMCRZW2il2VyON9c5fVU/Q
 OHh9L64RwGgj65NY8Uc6mGnNl+yQBMQt4o/p+8etJc4N8Ax532XztcCEGKhEcT1oLWHI8aQ4Q8y
 aOzsJRAIkR8gPXji5LbdFVMvFDOgf2Ej3K2Yby/ljN6oEs7JMRNPDC72omhCsX42ww+k
X-Received: by 2002:a05:6a00:440a:b0:886:458a:42e9 with SMTP id
 d2e1a72fcca58-8e7c8671b30mr3489505b3a.49.1797014912398; 
 Fri, 11 Dec 2026 10:48:32 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:31 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v7 00/69] kvargs: add numeric conversion helpers and use them
Date: Fri, 11 Dec 2026 10:45:15 -0800
Message-ID: <20261211184829.1063545-1-stephen@networkplumber.org>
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

Library (patches 9 to 12, 67)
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

Patch 13 fixes the EAL -m, -n and -r options, which use atoi().

Patches 14 to 66 and 68 to 69 convert 47 drivers, deleting 65 local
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

v7:
  - split the helper patch in two new code then tests.
  - kvargs: pick the base by retrying the conversion as hexadecimal when
    the decimal pass stops on an 'x', rather than working the base out up
    front (Konstantin Ananyev).
  - baseband/null: reject an empty socket_id value, which strtol() took
    as socket 0 (Bruce Richardson).

Stephen Hemminger (69):
  net/i40e: propagate VF queue number parse errors
  net/bnxt: propagate devargs parsing errors
  net/vhost: fix devargs parsing into wrong width
  baseband/null: fix socket ID parsing into wrong width
  net/octeontx: fix port count parsing into wrong width
  ml/cnxk: fix max queue pairs parsing into wrong width
  baseband/la12xx: fix devargs parsing into wrong width
  net/ring: make NUMA node signed
  kvargs: add numeric conversion helpers
  test/kvargs: add numeric conversion cases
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
 drivers/net/bonding/rte_eth_bond_args.c       |  71 +--
 drivers/net/bonding/rte_eth_bond_pmd.c        |   8 +-
 drivers/net/cnxk/cnxk_ethdev_devargs.c        | 353 +++--------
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
 lib/kvargs/rte_kvargs.c                       | 597 ++++++++++++++++++
 lib/kvargs/rte_kvargs.h                       | 314 +++++++++
 77 files changed, 2386 insertions(+), 2256 deletions(-)

-- 
2.53.0


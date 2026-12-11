Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685F4606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 17:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e89EFUg7
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 16A3C40E01;
	Fri, 11 Dec 2026 18:38:34 +0100 (CET)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by mails.dpdk.org (Postfix) with ESMTPS id B8A6D40DDC
 for <dev@dpdk.org>; Fri, 11 Dec 2026 18:38:32 +0100 (CET)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f05b465cd1so7183015ad.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 09:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797010711;
 x=1797615511; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/7qrm+AS8rhIbRXt5t3yQkCxpUCPIoIql3UJxlRlDFU=;
 b=e89EFUg7weUfsSuhl1/aClvBpmaZwLO8Sd5LauT8s/VmSKw0gWqkIPX5CDn4tnVQvo
 lGgibrfI2I+xKwziHxANkhxof3PeKSp4EcWrOf9ydGqG7651WrZA/AQhRfnpXiZADbfu
 nJqLdfYnfdZZ2QdILAPcXb080bkfQKTDOS+Njf7ievLu4Srams5/owGTtqwblToYtFjB
 GuJgzBn+awZbFXGNkPgQj4bOlydUwkeH5svQjpSgNn/jDf4WEk4fIwZ70CxftKpMwm3K
 08XFU/0nNE/f3D6kaZZrhdgvw+WRSXeIQIXIOHdHcXp171tGQnAZ9SUDBN5VHZ5gawMf
 LIOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010711; x=1797615511;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/7qrm+AS8rhIbRXt5t3yQkCxpUCPIoIql3UJxlRlDFU=;
 b=yE1H0qH32XSLW2lCutZoqNv5A3Hpwg1Wy5ZJYwapvrYnYDbxMFlFEEtnWG+n0Y9ESC
 XB1gte8Gd3oIyR/+8YhlpiO14nJi1w5hEccjI3t7jWNOmy8+6xO3qhwQKa2V36L5hH7s
 HhHKlH0tpF4L+pJJ9rjLGLL+meg4t66M40lllbSEizETMkutY6dWcPEYgsrPdnZjua5S
 YZhKyXlh5mgamG3LeuOLXVS3XlWHgssekofkOrq4LSdE5cPms+kTTI26/7hDIodVsGJn
 BMBkmirZFhUutyvhasKkxiUmgFSU5LvtIsYLyzgYZFs9DhHz6/wFGvw2CCGNEnL8yP6S
 hkUA==
X-Gm-Message-State: AB4q+uFPztkm6oqbrGIiCd3XLiUXqrZz2I1OUM3kgh4GzS/N8O3bbuis
 jDhL/5UXQY5s02vnRl60QjdLnunXxa6XseRe+nou1/AWMpB+2gIyzV7UT1NbduS1kXCp/3uYbUs
 Lals37/g=
X-Gm-Gg: AZFdTZf1QC6YSAC+zT0VAi1bWNwCyCC9+kp8D8nhbfo04EK5Nfiyp325LncCDd4gTUx
 TmFs0CXOY5adIxjwrPom7t8GbFyRMW0MlrsU0a4NjvX7jhhSW0Yo+zySmI/QzgcS/fkuFN6W3EA
 8dYEQOKixYBhsQ9NKDYerVAb7A0U1sjQayRwpakWhyQnVjNstnnUJ++n0TLBEqk4VsSNLhx33xN
 /1VWHMhKXHpUfmltdi0pa6dRUGJxogtRH7uUrdlJpULgEFx8GCpssPFA55iTwDldKNkINxjTyd9
 agFjg5eFQD+YCkJtsCC7/n4xMjj4sbMPzbrb4UiLudIeJmk3xAvdu/7Mh6TzPUH2u8xuNvQBN4f
 7fQgpKT8VCdox6/ZKUIIOubkAX+j0oCna6QP1vksppMhPUohq4thPLZjKR2r1VwM4dKtyjXe7X8
 BZ8wupTX0K78oxyRCf8XQYTxL1Ocfwo3dD7ykwai9bAmxmAV0yVIeB21uw6p8KiMkp2kVf0Mx+z
 ZSAaMib2kvUGVpVVmar+k+I4Fc2zwGJ1drbiGcAiuk0lPOmzidpOvbnRWnOGNudPxoAEczjVzhg
 nX7j5wSA0bWcUL60JZHZoKXslRTgvcDOlhuYYN/TH0GgARoYTeDmGS423BW10FSoCYZ8VAs=
X-Received: by 2002:a17:902:d551:b0:2f1:8fcd:80eb with SMTP id
 d9443c01a7336-2f47b58507fmr32729505ad.8.1797010710813; 
 Fri, 11 Dec 2026 09:38:30 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d990c6csm22283015ad.32.2026.12.11.09.38.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:38:30 -0800 (PST)
Date: Fri, 11 Dec 2026 09:38:29 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Cc: dev@dpdk.org
Subject: Re: [PATCH v4 00/11] net/nbl: add Draco support
Message-ID: <20261211093829.3b6fffe0@phoenix.local>
In-Reply-To: <20261211014850.1964287-1-dimon.zhao@nebula-matrix.com>
References: <20261126073430.3168813-1-dimon.zhao@nebula-matrix.com>
 <20261211014850.1964287-1-dimon.zhao@nebula-matrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 09:48:38 +0800
Dimon Zhao <dimon.zhao@nebula-matrix.com> wrote:

> This series adds support for Nebulamatrix Draco adapters to the NBL PMD.
> 
> All supported features in this series were tested on physical Leonis and
> Draco adapters. The tests covered PF and VF operation, packet forwarding,
> statistics and extended statistics, VLAN offloads, MTU, promiscuous mode,
> and device information.
> 
> Changes in v4:
> - Flush mailbox writes by reading back the register just written.
> - Use prefixed access macros only for mailbox fields whose offsets
>   differ between Leonis and Draco.
> - Carry the VSI type in GET_VSI_ID and document how the kernel obtains
>   the source function ID.
> - Check the doorbell index limit at compile time and honor the Rx VLAN
>   strip setting when reporting Draco packet metadata.
> - Read hardware xstats outside the lock and fix cleanup on initialization
>   failure.
> 
> Changes in v3:
> - Fold the Leonis Tx VLAN fallback stride fix and its size check into
>   the Tx/Rx burst patch so the series applies directly to dpdk-next-net.
> 
> Changes in v2:
> - Defer Draco PCI matching until the Tx and Rx burst paths are available.
> - Use the same coexistence check in the PF and channel paths. Keep the
>   product type in the channel manager and align the GET_VSI_ID mailbox
>   response with the kernel driver.
> - Use the 16-byte Draco Rx extension header from datapath enablement and
>   apply the configured Rx VLAN strip state at port start.
> - Extend narrow Draco hardware counters to 64 bits across samples.
> - Keep the Leonis Tx fallback stride fix in its standalone patch and
>   check the Leonis VLAN fallback header size at compile time.
> - Add the Draco entry to the DPDK 27.03 release notes.
> 
> Dimon Zhao (11):
>   net/nbl: prepare common interfaces for draco
>   net/nbl: add draco HW layer
>   net/nbl: add draco channel layer
>   net/nbl: add draco resource layer
>   net/nbl: add draco dispatch layer
>   net/nbl: add draco device layer
>   net/nbl: support draco queue setup and release
>   net/nbl: support draco Tx and Rx burst
>   net/nbl: support draco stats and xstats
>   net/nbl: support draco hardware VLAN offload
>   doc: update nbl driver guide for draco
> 
>  doc/guides/nics/nbl.rst                       |   8 +
>  doc/guides/rel_notes/release_27_03.rst        |   6 +
>  drivers/net/nbl/meson.build                   |   2 +
>  drivers/net/nbl/nbl_core.c                    |  19 +-
>  drivers/net/nbl/nbl_core.h                    |  10 +
>  drivers/net/nbl/nbl_dev/nbl_dev.c             | 339 ++++++++++++++----
>  drivers/net/nbl/nbl_dev/nbl_dev.h             |  15 +-
>  drivers/net/nbl/nbl_dispatch.c                | 194 +++++++---
>  drivers/net/nbl/nbl_dispatch.h                |   1 +
>  drivers/net/nbl/nbl_ethdev.c                  |   9 +
>  drivers/net/nbl/nbl_hw/nbl_channel.c          | 125 ++++---
>  drivers/net/nbl/nbl_hw/nbl_channel.h          |  53 ++-
>  drivers/net/nbl/nbl_hw/nbl_hw.h               |   4 +
>  .../nbl_hw/nbl_hw_draco/nbl_hw_draco_snic.c   | 244 +++++++++++++
>  .../nbl_hw/nbl_hw_draco/nbl_hw_draco_snic.h   |  62 ++++
>  .../nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.c   | 279 ++++++++++++++
>  .../nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.h   |  10 +
>  .../nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.c |   3 +-
>  .../nbl_hw/nbl_hw_leonis/nbl_hw_leonis_snic.h |   1 -
>  drivers/net/nbl/nbl_hw/nbl_resource.h         |  75 ++++
>  drivers/net/nbl/nbl_hw/nbl_txrx.c             |  85 ++++-
>  drivers/net/nbl/nbl_include/nbl_def_channel.h |  21 +-
>  .../net/nbl/nbl_include/nbl_def_dispatch.h    |   7 +-
>  drivers/net/nbl/nbl_include/nbl_def_hw.h      |   5 +
>  .../net/nbl/nbl_include/nbl_def_resource.h    |   6 +-
>  drivers/net/nbl/nbl_include/nbl_include.h     |  15 +
>  26 files changed, 1411 insertions(+), 187 deletions(-)
>  create mode 100644 drivers/net/nbl/nbl_hw/nbl_hw_draco/nbl_hw_draco_snic.c
>  create mode 100644 drivers/net/nbl/nbl_hw/nbl_hw_draco/nbl_hw_draco_snic.h
>  create mode 100644 drivers/net/nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.c
>  create mode 100644 drivers/net/nbl/nbl_hw/nbl_hw_draco/nbl_res_draco.h
> 
> 
> base-commit: baff659fce98bdabe904c4061970a03fdc0f9b6f

Still lots of issues from AI review.
Most disconcerting large copy/paste of code.

Subject: Re: [PATCH v5 00/11] net/nbl: add Draco support

Series applies cleanly to next-net and every commit builds with
-Dwerror=true.


Series

Warning: Leonis fixes and behaviour changes are buried in Draco
patches

  Several hunks change existing Leonis behaviour in code that is in
  25.11:

    02/11  mailbox write: 400us delay replaced by a readback
    03/11  nbl_chan_setup_chan_mgt() leaked mailbox on
           state_bitmap_init_fail
    08/11  Rx tail wrap flag ORed into bit 0 of the index
    08/11  Tx doorbell now carries tail and wrap; Rx doorbell
           written after every refill batch

  The Rx tail encoding and the mailbox leak are bug fixes that
  should go to stable. Move these into separate patches at the
  start of the series, each with Fixes: and Cc: stable@dpdk.org:

    Fixes: edeb40df98cb ("net/nbl: support device start and stop")
    Fixes: a1c5ffa13b2c ("net/nbl: add channel layer")

  The doorbell format and mailbox delay changes are not stable
  material but still belong in their own Leonis patch, so a
  regression on Leonis bisects to something other than "add draco
  Tx and Rx burst".


[PATCH v5 02/11] net/nbl: add draco HW layer
[PATCH v5 04/11] net/nbl: add draco resource layer

Warning: nbl_hw_draco_snic.c and nbl_res_draco.c are copies of the
Leonis files

  diff against nbl_hw_leonis_snic.c is about 50 lines, nearly all
  renames; the only functional addition is capture_bdf(). The same
  applies to nbl_res_draco.c vs nbl_res_leonis.c (bits table and
  capture_bdf() call in res_start), and the mailbox register
  defines and qinfo structs in nbl_hw_draco_snic.h duplicate the
  Leonis header.

  Every future fix now has to be made twice, as the recent
  rte_free() vs free() fix in nbl_res_setup_ops() already was.

  Use one snic HW file and one resource file with the product
  differences in data, e.g. a capture_bdf op that is NULL for
  Leonis and an optional bits table:

	if (hw_ops->capture_bdf) {
		ret = hw_ops->capture_bdf(priv, &func_id, &mgt_pf);
		if (ret)
			return ret;
		common->mgt_pf = mgt_pf;
	}

Info: capture_bdf() returns func_id that no caller uses, and always
returns 0. Drop the func_id argument unless a later series needs it.


[PATCH v5 05/11] net/nbl: add draco dispatch layer

Info: NBL_DISP_CTRL_LVL_MGT branch in nbl_disp_draco_init() is dead

  06/11 rejects Draco PFs without coexistence before dispatch is
  used, so "NBL_IS_NOT_COEXISTENCE(common) && !common->is_vf" can
  never be true here. Use NBL_DISP_CTRL_LVL_NET unconditionally.

Info: adding sfid grows the GET_VSI_ID request from 4 to 6 bytes for
Leonis as well. Confirm the Leonis kernel driver accepts the longer
request.


[PATCH v5 07/11] net/nbl: support draco queue setup and release

Info: add size checks for the new extension headers, as 03/11 does
for the mailbox descriptors:

	static_assert(sizeof(struct nbl_tx_ehdr_draco) == 16,
		      "Invalid Draco Tx extension header");
	static_assert(sizeof(struct nbl_rx_ehdr_draco) == 16,
		      "Invalid Draco Rx extension header");


[PATCH v5 09/11] net/nbl: support draco stats and xstats

Info: the 32-bit counter extension depends on the sampling period

  A 32-bit packet counter at 100G with 64 byte frames wraps in
  about 29 s; NBL_ALARM_INTERNAL is 10 s. That margin halves with
  each doubling of port speed. Put the constraint next to the
  counter table so a later change to the interval or a faster
  part does not silently lose wraps.


[PATCH v5 10/11] net/nbl: support draco hardware VLAN offload

Warning: nbl_dev_port_start() error path leaves the port in user
network mode

  nbl_userdev_port_config(adapter, NBL_USER_NETWORK) runs first.
  If cfg_rss_hash() or nbl_vlan_offload_set() then fails, the
  function returns without switching back to NBL_KERNEL_NETWORK,
  unlike the nbl_dev_txrx_start() failure path below it. Use a
  common unwind:

		ret = disp_ops->cfg_rss_hash(...);
		if (ret) {
			NBL_LOG(ERR, "Rx extension header config failed %d", ret);
			goto restore_kernel;
		}
	...
	restore_kernel:
		nbl_userdev_port_config(adapter, NBL_KERNEL_NETWORK);
		return ret;

Warning: Rx VLAN parse is configured without an ACK

  nbl_disp_chan_cfg_rx_vlan_parse_req() passes ack = 0, so
  msg.ack_err is never filled in by the kernel and
  rte_eth_dev_set_vlan_offload() returns success even if the PF
  rejects the request. cfg_rss_hash uses ack = 1 for the same kind
  of request. Use ack = 1, or add a comment explaining why the
  kernel cannot acknowledge this message.

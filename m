Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92CCA606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 15:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ec+1qdy1
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6135F4023E;
	Tue, 15 Dec 2026 16:01:46 +0100 (CET)
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com
 [209.85.210.182])
 by mails.dpdk.org (Postfix) with ESMTPS id 4012540190
 for <dev@dpdk.org>; Tue, 15 Dec 2026 16:01:42 +0100 (CET)
Received: by mail-pf1-f182.google.com with SMTP id
 d2e1a72fcca58-8b612fd74e1so392292b3a.0
 for <dev@dpdk.org>; Tue, 15 Dec 2026 07:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797346901;
 x=1797951701; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lSwqx/If3Ka5n+kS5IxoJJHsIAoS+AbZqd2k5x5ObXA=;
 b=ec+1qdy1PPux7+JWNnbGLOvyUNj4Iq9vPyniRL7hNwOujVsKWGcZyg71w5G8acOv9X
 qjg0+bpEmV/jU7pPa+vQL/PoY01AxAwJvAaaNEEWx9e7Mch0/HzXJRdn2VQMOWqYjFe6
 kHtyTHuMRLV8gkep6yJcyQSxOHekRTFnTcoCJZnfvF7mtAHwnJ1OnAYmaNIVn74FFXdv
 cg1oYOb2yvBUp6s7R6sw9gq864mXHnMVJf5cxH/5lxESOwx7eF0OWCX4sHDZs2fQD9D3
 ojvbO+VzhU8wFODLAJ7bb8chGa50N3m6BWaMfLlo2Go50H38uRvYrzbOJ3/xHW3H/+vZ
 DO6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346901; x=1797951701;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lSwqx/If3Ka5n+kS5IxoJJHsIAoS+AbZqd2k5x5ObXA=;
 b=MlTTdHE5MBtsS0RnqXSpQsy2jphEFqWYEujSOahKrroNDKkkn7s4baf1Z07xMA3g9h
 YT1ufXfyjukXFvb92E6ZFDt7A9icvtjfNHBoXVwZ5ThFevcEFwZIKDM1bRtbBYAazT0t
 IyYT8VxlorBgdxuzNn0RceD4AR5Z2Ljxud/rzHGzPL/tYtF7vq6UUUBuqvMOK+07tChb
 rlwbOc0pjIeNeYrpIcz5sgdPI9B/iUiJOl0ZkB9Inm/k4edydzR+hnTQJnu5DQxUHRaS
 U95Teht/hLPth41wuj0/SEd0zkmMV5dhPMfBbDL+v1G3a+vLqkoynWb10woY50l8AyQU
 /Xrg==
X-Gm-Message-State: AB4q+uEzuY45+78xHNsSeHPz+kdJg+miGRcJfJsnitHcJztncgCZQL4p
 mDreZSXehPR5EfDYfLFuGIP+pLWU6bWYEzWDwWc1qjbPILOtfwFuUlbF5b0lRU5Nodc=
X-Gm-Gg: AZFdTZfVdMYlcIJvckmVhD/6q8smHv2bC4U0/ywIULZFT5Lfp14b04wlOmMBmaG9lrR
 CrNL9Qt6rDatF65GtvnaTrAsY/ce+PC3WE01DQ+vGSptea55/6WULDAn+bWeiBLz5hcSwmJZCnO
 RKNkCfiNCbWyrsHb4XD5PttvsKV1AMWr5iU7UkGwzTp6Yt8lhTDRw5cSab2UXRTs6tGzgD47hWX
 3d9EUZAyVsHVZfCqCthZhVe6DfZvf47vt6glpxEszef8i23IF/NVK+YTfZAI6TAbpBofynj+Dft
 Ji4Cp44k4BCoB8CCGLZLVr+wQQlD+kk7yRZwbN5Ow7osOydpxn1lhJi+0JuGgIbPiqiCEdXIXV8
 bRhkfkf3aHi91btPXLRHgiXKbjaEEDuDJ+mXHFSQibIrIUwsLGRT84ABXQ867+zdsRdZksOEPjA
 rRVrl3APDiE8iIO4el5aIguQCy4a0v5Lr1OKVm6j+obPY+ImlMO4QbTfE42kdA6EYy47M5RU2SB
 EcIkT256LG4o8+FqIEC/XrzUGD6jBUcw6bDjVSgSxmbbp2UEndW85Qq0FpjXP6nKWxUFyhWWpqz
 zg8jV4LcgLfBXMluiOeUKShtRk7/rVqeRpeZdLaKwP+Z4ch8WrDBEquZPW7aDOf9nJ/QSSk=
X-Received: by 2002:a17:90a:e18d:b0:3b0:ae41:2711 with SMTP id
 98e67ed59e1d1-3b931b0755fmr2060263a91.24.1797346900530; 
 Tue, 15 Dec 2026 07:01:40 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9352f1945sm4255191a91.14.2026.12.15.07.01.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:01:40 -0800 (PST)
Date: Tue, 15 Dec 2026 07:01:38 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Joshua Washington <joshwash@google.com>
Cc: dev@dpdk.org
Subject: Re: [PATCH v3 00/12] net/gve: stability fixes and DQO scattered Rx
 support
Message-ID: <20261215070138.27d348c2@phoenix.local>
In-Reply-To: <20261215074900.3062105-1-joshwash@google.com>
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261215074900.3062105-1-joshwash@google.com>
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

On Mon, 14 Dec 2026 23:48:46 -0800
Joshua Washington <joshwash@google.com> wrote:

> This patch series collects 11 bug fixes followed by DQO scattered Rx
> support for the GVE PMD:
> 
> Fixes (patches 01-11):
> - Disable per-queue start/stop ops until individual queue lifecycle
>   commands are supported, preventing device/driver ring desync.
> - Free partially received GQI Rx chains on queue teardown and avoid
>   allocating an extra unposted mbuf in GQI Rx queue setup.
> - Guard against integer underflow in GQI Rx when frag_size < GVE_RX_PAD
>   and against integer truncation / descriptor bounds violations in GQI
>   QPL Tx.
> - Stop counting normal ring-exhaustion backpressure as oerrors in DQO
>   Tx.
> - Disable unsupported TCP LRO/RSC offload and drop multi-segment Rx
>   packets when scatter is disabled in DQO.
> - Reject non-power-of-2 ring sizes in DQO Rx/Tx setup, handle RSS
>   allocation failures cleanly without corrupting cached state, and
>   reject unsupported flow attributes and item masks.
> 
> Feature (patch 12):
> - Add scattered Rx offload support for the DQO descriptor format.
> 
> Changes in v3:
>   - Bound frag_size against rxq->rx_buf_len in GQI Rx before subtracting
>     GVE_RX_PAD (patch 03).
>   - Check DQO Rx buffer sizes against the configured port MTU rather than
>     max_mtu at queue setup, port start, and MTU updates, and update the
>     scattered Rx documentation accordingly (patches 07 and 12).
>   - Document the unconditional rx_tail update in the commit message for
>     patch 07.
>   - Update the stale RSS cache comment in gve_dev_configure() and remove
>     redundant NULL/size checks across RSS helpers (patch 09).
>   - Deduplicate flow item mask validation across protocol parsers using a
>     shared helper (patch 10).
> 
> Changes in v2:
>   - Patch 07/12: Guard against NULL rxm / duplicate rx_buf_id in
>     gve_rx_burst_dqo() before pushing to completed_buf_list or
>     dereferencing rxm.
>   - Patch 07/12: Remove redundant rxq->ctx cleanup in
>     gve_release_rxq_mbufs() already handled by patch 02/12.
>   - Patch 09/12: Zero gve_rss_conf up front and clean up via
>     gve_free_rss_config() on allocation failure in gve_init_rss_config().
>   - Patch 10/12: Enforce full-field masks (all-0s or all-1s per field)
>     across all supported flow item parsers, rejecting partial masks.
>   - Patch 12/12: Replace dead RTE_MAX(mtu, priv->max_mtu) with
>     priv->max_mtu for DQO in gve_rx_check_scatter() and log "Max MTU"
>     for DQO.
>   - Patch 12/12: Validate frag_len <= rxq->rx_buf_len in
>     gve_rx_seg_invalid_dqo().
> 
> Jasper Tran O'Leary (7):
>   net/gve: disable unsupported TCP LRO offload
>   net/gve: drop multi-seg Rx packets if scatter is off
>   net/gve: reject non-power-of-2 ring sizes on DQO
>   net/gve: properly handle RSS realloc failures
>   net/gve: reject unsupported flow attributes and item masks
>   net/gve: fix mbuf leak on GQI Rx queue start
>   net/gve: support scattered Rx for DQO
> 
> Joshua Washington (3):
>   net/gve: fix integer underflow in GQI Rx path
>   net/gve: fix integer truncation in GQI QPL Tx path
>   net/gve: do not count unsent DQO Tx packets as oerrors
> 
> Mark Blasko (2):
>   net/gve: disable queue start and stop
>   net/gve: free partially received GQI Rx packet
> 
>  doc/guides/nics/features/gve.ini       |   3 +-
>  doc/guides/nics/gve.rst                |  16 ++
>  doc/guides/rel_notes/release_27_03.rst |   4 +
>  drivers/net/gve/base/gve_adminq.c      |   4 -
>  drivers/net/gve/gve_ethdev.c           |  89 ++++---
>  drivers/net/gve/gve_ethdev.h           |  18 +-
>  drivers/net/gve/gve_flow_rule.c        | 320 ++++++++++++++++++++-----
>  drivers/net/gve/gve_rss.c              |  69 ++----
>  drivers/net/gve/gve_rss.h              |   7 +-
>  drivers/net/gve/gve_rx.c               |  54 +++--
>  drivers/net/gve/gve_rx_dqo.c           | 167 ++++++++++---
>  drivers/net/gve/gve_tx.c               |  59 +++--
>  drivers/net/gve/gve_tx_dqo.c           |  25 +-
>  13 files changed, 609 insertions(+), 226 deletions(-)
> 

Applied to next-net

Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11EC7606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DaQCOvWN
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AFE5A40DF5;
	Fri, 11 Dec 2026 20:30:11 +0100 (CET)
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com
 [209.85.167.197])
 by mails.dpdk.org (Postfix) with ESMTPS id EB01E402E4
 for <dev@dpdk.org>; Fri, 11 Dec 2026 20:30:09 +0100 (CET)
Received: by mail-oi1-f197.google.com with SMTP id
 5614622812f47-4a41f46d629so1872288b6e.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 11:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017408; x=1797622208; darn=dpdk.org;
 h=content-type:cc:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yPiaPQ5ICUBtpdaJAogUXsQcBPQAepsP4a5TA9J2HRM=;
 b=DaQCOvWNhhp2YMQ6rlXgE6H3lbbsJPexzXxGeERrPDPn/6lAlwRKEd0DLXvQQX77G1
 DPND71RzuXeSgzuiVI6xQ9fnuFzBRIw5S4YGk65yryJod9tk+T5j277wrm8o15ssMPLT
 Jb0BlHPk4HKgl2nJXoYTJdtTsF6giMreLv6foY6Gog9oXbr9luFdW0AJsmGr/VVzA1cD
 fwjF8n2gnDGqY+7DfWUr4HwUCZLOOtZ+CqmHOXV5qOJ4GCQQq6dpKnXOT8jWCTc+6+x9
 mmSsvfGiXGfEHB61gwArpwi3wTbxd+sdsPqhzWfU4BouGOKrpoSvrJ1WmEh9l1DiU9f5
 6Xvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017408; x=1797622208;
 h=content-type:cc:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yPiaPQ5ICUBtpdaJAogUXsQcBPQAepsP4a5TA9J2HRM=;
 b=a8mUx6IAzk3NNi+9/W0r67BftaiCeqKHNqld88qb30XdEB2xkWSKuYaG4ii4rQXP6s
 N/Al2iyd8fGsOSBOm0NRB8ZH4SJEYyN9J1ApsXt4lZ78YMZ5GX4MXt9rqMyuLVTiwv4o
 fagOppIe4buoiY/wPN6BsY9CzXlD7rQbzC9OuAdqoE1k8sDhVDLlZAwzyAYdHM2FR1r9
 yojB9csxylVCIY9fKWdu38dKnXEIPOOjkZADAW2P11oOoPBG8dq9aj/JLLPGlTt1Lifm
 TcLvZ9Kk0rDiTp4vX00RZwB1H+TU73/cDnbcDzGn0yrmo+h6zMBC4MUzods41MOFMi93
 x3Vg==
X-Gm-Message-State: APuU4Z+zo2E1BNu9On4+vgOX5wP7yvfQokATcxhWHPjb9+s+yMSX7Qpp
 pomdeK87ObP+oCZq4NU97G5NukdieoirTvyuHp3srm+gS0qc7+4ORNrf/mu3qXbFjDJjt+NOfI1
 9p5YoeVPIEWWVdWaZbCrC/vMc1yctMeEPcuKzYSnHRd0WQarMShR9+Cbl73flX03FG3eZciV9yZ
 xrPmqrXJJtPB1XxqfZHEMhtT1/ngloR+ZPGQ==
X-Received: from iovb20.prod.google.com ([2002:a05:6602:2494:b0:9cb:4cd1:ccdf])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:6703:b0:54f:c850:fa53 with SMTP id
 5614622812f47-57fc6058c09mr4255412b6e.17.1797017408280; 
 Fri, 11 Dec 2026 11:30:08 -0800 (PST)
Date: Fri, 11 Dec 2026 11:29:52 -0800
In-Reply-To: <20261203232637.1044501-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211193006.1489420-1-joshwash@google.com>
Subject: [PATCH v2 00/12] net/gve: stability fixes and DQO scattered Rx support
From: Joshua Washington <joshwash@google.com>
Cc: dev@dpdk.org, blasko@google.com, jtranoleary@google.com, 
 Joshua Washington <joshwash@google.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series collects 11 bug fixes followed by DQO scattered Rx
support for the GVE PMD:

Fixes (patches 01-11):
- Disable per-queue start/stop ops until individual queue lifecycle
  commands are supported, preventing device/driver ring desync.
- Free partially received GQI Rx chains on queue teardown and avoid
  allocating an extra unposted mbuf in GQI Rx queue setup.
- Guard against integer underflow in GQI Rx when frag_size < GVE_RX_PAD
  and against integer truncation / descriptor bounds violations in GQI
  QPL Tx.
- Stop counting normal ring-exhaustion backpressure as oerrors in DQO
  Tx.
- Disable unsupported TCP LRO/RSC offload and drop multi-segment Rx
  packets when scatter is disabled in DQO.
- Reject non-power-of-2 ring sizes in DQO Rx/Tx setup, handle RSS
  allocation failures cleanly without corrupting cached state, and
  reject unsupported flow attributes and item masks.

Feature (patch 12):
- Add scattered Rx offload support for the DQO descriptor format.

Changes in v2:
  - Patch 07/12: Guard against NULL rxm / duplicate rx_buf_id in
    gve_rx_burst_dqo() before pushing to completed_buf_list or
    dereferencing rxm.
  - Patch 07/12: Remove redundant rxq->ctx cleanup in
    gve_release_rxq_mbufs() already handled by patch 02/12.
  - Patch 09/12: Zero gve_rss_conf up front and clean up via
    gve_free_rss_config() on allocation failure in gve_init_rss_config().
  - Patch 10/12: Enforce full-field masks (all-0s or all-1s per field)
    across all supported flow item parsers, rejecting partial masks.
  - Patch 12/12: Replace dead RTE_MAX(mtu, priv->max_mtu) with
    priv->max_mtu for DQO in gve_rx_check_scatter() and log "Max MTU"
    for DQO.
  - Patch 12/12: Validate frag_len <= rxq->rx_buf_len in
    gve_rx_seg_invalid_dqo().

Jasper Tran O'Leary (7):
  net/gve: disable unsupported TCP LRO offload
  net/gve: drop multi-seg Rx packets if scatter is off
  net/gve: reject non-power-of-2 ring sizes on DQO
  net/gve: properly handle RSS realloc failures
  net/gve: reject unsupported flow attributes and item masks
  net/gve: fix mbuf leak on GQI Rx queue start
  net/gve: support scattered Rx for DQO

Joshua Washington (3):
  net/gve: fix integer underflow in GQI Rx path
  net/gve: fix integer truncation in GQI QPL Tx path
  net/gve: do not count unsent DQO Tx packets as oerrors

Mark Blasko (2):
  net/gve: disable queue start and stop
  net/gve: free partially received GQI Rx packet

 doc/guides/nics/features/gve.ini       |   3 +-
 doc/guides/nics/gve.rst                |  19 ++
 doc/guides/rel_notes/release_27_03.rst |   4 +
 drivers/net/gve/base/gve_adminq.c      |   7 +-
 drivers/net/gve/gve_ethdev.c           |  90 +++++--
 drivers/net/gve/gve_ethdev.h           |  18 +-
 drivers/net/gve/gve_flow_rule.c        | 349 +++++++++++++++++++++----
 drivers/net/gve/gve_rss.c              |  70 ++---
 drivers/net/gve/gve_rss.h              |   7 +-
 drivers/net/gve/gve_rx.c               |  45 ++--
 drivers/net/gve/gve_rx_dqo.c           | 166 +++++++++---
 drivers/net/gve/gve_tx.c               |  59 ++++-
 drivers/net/gve/gve_tx_dqo.c           |  25 +-
 13 files changed, 642 insertions(+), 220 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


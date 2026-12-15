Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DB3606A327
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MZTeKQrk
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4827B401C2;
	Tue, 15 Dec 2026 08:49:05 +0100 (CET)
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com
 [209.85.210.69])
 by mails.dpdk.org (Postfix) with ESMTPS id 10BAE40169
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:49:04 +0100 (CET)
Received: by mail-ot1-f69.google.com with SMTP id
 46e09a7af769-8628955a085so424695a34.3
 for <dev@dpdk.org>; Mon, 14 Dec 2026 23:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797320943; x=1797925743; darn=dpdk.org;
 h=content-type:cc:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8cDUetk1nnuZDpE/cKaKcIUBZQuRBsu2UYTMYAFk9l0=;
 b=MZTeKQrk40ZLiW/jOqtDPNoBKKWcpCQu0iCBZcTTeGrc7z/oHvi5ijIszChBvFpAqs
 PxSUI+9fgnW12xp47Txl0eB0uOXc+WxBTMvchC/CJkXW1PPzZjKobSy8sfquapwLffDh
 7lXu3i1n7q+nNEsddNfeceq7LeZ/aaSQYUuKkw2e46nyeAyjONrQDKKFgU4iLZqiGv+a
 zeobhs3NKaTw8sM0j+3XiJU2otzViLQ8VdrnR1R1AvylpA0rGM2xYQIW7ohiyi+KPLq1
 b3ckA61/05XnqNY0L16o/vVDO826aNMvdS2zIL/WkVhAhKgzl0Ep8mN4xjCp44yWxYzT
 qpag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797320943; x=1797925743;
 h=content-type:cc:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8cDUetk1nnuZDpE/cKaKcIUBZQuRBsu2UYTMYAFk9l0=;
 b=CRtzubjRHJwthab8euBgBnY4CvmVAJ4JZT1HCapJLalQC5nK79zAwSd5R2WO9tHm8p
 1jqlNWqmLAu0g+TfVs0poR3mTFCBKJ2bsVks1ii+tns7Q7O5zIHrJ/iAiFmxyCycOxxH
 bt44U5AMwQGUaexjU8jiIyEjKOTvXsPADhxAX0z+WN+aPUaD/3BT856hU7GcsB1g8oMF
 7d3TmFRzF3zdLXV4wkSdRUa2x7cRrPVxEFhaIn9/Sysk/A3ksWpSixC7yECu81pqfU6h
 v260wf697clZak0pWi7qDWtHSZzCA+LOwcPxrDWJ2zKqRMzE/VkquhPSoscttjLdcl/F
 NljQ==
X-Gm-Message-State: APuU4Z/bS3w9sbGHKzucycfIPcCL/kgkxUJcuZCBWpB3OmjBYiXJMl6T
 7DV5l1JeeDNerLLNANjVGtzQ7QmLZn+dBP3i/u2n8UVF7Po93DrkPt/LV59EsRzf3RnKEJYTgDD
 UwuZXmuf50GwxZppqmvA3rbtFRC/NUyRXEaWmj2gHPbBHNJsogRRwZifh4DkRsk8Sf3c1TqOkP2
 O3oLKORHPeoiDThgcd9FDf+el1zjBZBG7UgA==
X-Received: from ilbdf10.prod.google.com
 ([2002:a05:6e02:3e0a:b0:53b:d747:38b5])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:83d2:10b0:71b:bfbd:c632 with SMTP id
 006d021491bc7-71df9eba706mr777031eaf.13.1797320942388; 
 Mon, 14 Dec 2026 23:49:02 -0800 (PST)
Date: Mon, 14 Dec 2026 23:48:46 -0800
In-Reply-To: <20261203232637.1044501-1-joshwash@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215074900.3062105-1-joshwash@google.com>
Subject: [PATCH v3 00/12] net/gve: stability fixes and DQO scattered Rx support
From: Joshua Washington <joshwash@google.com>
Cc: dev@dpdk.org, Joshua Washington <joshwash@google.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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

Changes in v3:
  - Bound frag_size against rxq->rx_buf_len in GQI Rx before subtracting
    GVE_RX_PAD (patch 03).
  - Check DQO Rx buffer sizes against the configured port MTU rather than
    max_mtu at queue setup, port start, and MTU updates, and update the
    scattered Rx documentation accordingly (patches 07 and 12).
  - Document the unconditional rx_tail update in the commit message for
    patch 07.
  - Update the stale RSS cache comment in gve_dev_configure() and remove
    redundant NULL/size checks across RSS helpers (patch 09).
  - Deduplicate flow item mask validation across protocol parsers using a
    shared helper (patch 10).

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
 doc/guides/nics/gve.rst                |  16 ++
 doc/guides/rel_notes/release_27_03.rst |   4 +
 drivers/net/gve/base/gve_adminq.c      |   4 -
 drivers/net/gve/gve_ethdev.c           |  89 ++++---
 drivers/net/gve/gve_ethdev.h           |  18 +-
 drivers/net/gve/gve_flow_rule.c        | 320 ++++++++++++++++++++-----
 drivers/net/gve/gve_rss.c              |  69 ++----
 drivers/net/gve/gve_rss.h              |   7 +-
 drivers/net/gve/gve_rx.c               |  54 +++--
 drivers/net/gve/gve_rx_dqo.c           | 167 ++++++++++---
 drivers/net/gve/gve_tx.c               |  59 +++--
 drivers/net/gve/gve_tx_dqo.c           |  25 +-
 13 files changed, 609 insertions(+), 226 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


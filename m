Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A6A606A32C
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 23:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oREeWyo+
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 258DB402AD;
	Fri,  4 Dec 2026 00:26:42 +0100 (CET)
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com
 [209.85.210.69])
 by mails.dpdk.org (Postfix) with ESMTPS id 5676F40276
 for <dev@dpdk.org>; Fri,  4 Dec 2026 00:26:41 +0100 (CET)
Received: by mail-ot1-f69.google.com with SMTP id
 46e09a7af769-862a2ece202so601904a34.2
 for <dev@dpdk.org>; Thu, 03 Dec 2026 15:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796340400; x=1796945200; darn=dpdk.org;
 h=content-type:cc:from:subject:message-id:mime-version:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=dNNUyNSj6iAzDtSOc5dN3AoEINYzygEiIFtIFeYxFSc=;
 b=oREeWyo+hgxYpkTV/4MnCGrAafozvwajrf1wQzic3izH5enKsR/uC5LKo4clthgYXm
 M73Gae9HupJ7OfMxPFlI48RAcCvDolS6a3iYt5ruJoXJcpSc8iz7kkMSFmqOzV0J0FRk
 gbGxTAOVb3xb/wAVbE+sdaAD3glbdc1XJHk4x1jI6YJiRO9zZDXkgq2Pe6LWdabeqFQ4
 AGXTEBNm/7gmYlW5M4neQAsXKYjJQ5I80Sg2JTj01XefvY5GjjXFMyr23/L5aEJaCKas
 WGbOawcqQZZ3VAdnRPNr/BzTMc1QOAS+JwT7f/8ogw4Ei7XELNY/vk2GlahW5ePx2H2w
 Uysg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796340400; x=1796945200;
 h=content-type:cc:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dNNUyNSj6iAzDtSOc5dN3AoEINYzygEiIFtIFeYxFSc=;
 b=qFj4vXhQijT++OZcbRlJDYzbzHAmY9BCMI4D23kwKRa7Ba2SrIKJrkSkiOJVr40nxl
 fTWKWV4oapxKRMbquTjhAm2ESJFvvgFsL4Rz8ziMDLbjgyS9uAwwI0BPlna0pvR7f3rX
 vLuJz+9i763TygmJ+/MV4qspg2d4YUbMaUnVL8psDvLeY7oTgAdYUjuJNjE5EnxOGgzi
 KoS5C7O0mIW4A9GV7Zsdxi4uJTxw/6SrzyuccCCP5ZR715JJmpTv21BNrF3TNipvyElB
 MRVroiO43mBSG/9SQPmr3uzN67heDmXGGBtWGqoWLcx+rbpNorsVDcYgyoCNj2saFQaM
 sD6w==
X-Gm-Message-State: APuU4Z+wHVdDy/MnXjuuCHEYYLd7OUHF4eB4e3We3DJNh2aZTu2Upl0F
 kYdHPlFYkwVRQAP+CRMvO5zd0UkDJjtGKOT/WLLnGANsz+5nf/cFQVGmq72q0jKvggQbXFhpf3y
 KYZLFlc01JguB1+0sIdAedQEE72n8XTHiuX1UTl/s8rCI4Q5nCb8LWpNZ/zowtjhSRFFSe1djCH
 X8phklxw/TbuHp9zkUVcSH1nwApf2OIBVS0Q==
X-Received: from iocou8-n2.prod.google.com
 ([2002:a05:6602:c308:20b0:9e3:4b87:936d])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c2c9:10b0:71a:ea63:ac2c with SMTP id
 006d021491bc7-71bf21b675dmr128941eaf.84.1796340399751; 
 Thu, 03 Dec 2026 15:26:39 -0800 (PST)
Date: Thu,  3 Dec 2026 15:26:23 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203232637.1044501-1-joshwash@google.com>
Subject: [PATCH 00/12] net/gve: stability fixes and DQO scattered Rx support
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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
- Reject non-power-of-2 ring sizes in DQO Rx/Tx setup.
- Handle RSS allocation failures cleanly without corrupting cached state.
- Reject unsupported flow attributes and item masks.

Feature (patch 12):
- Add scattered Rx offload support for the DQO descriptor format.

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
 drivers/net/gve/gve_ethdev.c           |  86 ++++++---
 drivers/net/gve/gve_ethdev.h           |  18 +-
 drivers/net/gve/gve_flow_rule.c        | 241 ++++++++++++++++++++-----
 drivers/net/gve/gve_rss.c              |  53 +-----
 drivers/net/gve/gve_rss.h              |   7 +-
 drivers/net/gve/gve_rx.c               |  49 +++--
 drivers/net/gve/gve_rx_dqo.c           | 152 ++++++++++++----
 drivers/net/gve/gve_tx.c               |  59 ++++--
 drivers/net/gve/gve_tx_dqo.c           |  25 ++-
 13 files changed, 514 insertions(+), 209 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog


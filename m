Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A98C606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 21:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fpbxpEYg
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 340FB40696;
	Fri, 18 Dec 2026 22:37:09 +0100 (CET)
Received: from mail-pl1-x646.google.com (mail-pl1-x646.google.com
 [IPv6:2607:f8b0:4864:20::646])
 by mails.dpdk.org (Postfix) with ESMTPS id BE8A740260
 for <dev@dpdk.org>; Fri, 18 Dec 2026 22:37:07 +0100 (CET)
Received: by mail-pl1-x646.google.com with SMTP id
 d9443c01a7336-2f5837cf9c8so3632475ad.0
 for <dev@dpdk.org>; Fri, 18 Dec 2026 13:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797629826; x=1798234626; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kTqzpvnR6eh+YRo5dCTF6Toy9btNOfq5zmGM7txqkFA=;
 b=fpbxpEYgh7Kmuk+6WaVdQVAXDr26uJVKaQsGVo/cgg+VXh7eCYYj4cbgdIK+17YMmO
 zcIR4ankc0ePV4oPqcpj851pE50WtzgEtU+ql5eFD6wf43NQuErMGWqJjGN9H7bdRsS9
 chc/qLB0Zg6DiWwEj1RopA/FXzzzp74QRvS6XxmKJo/a44vSXKVKqnSFgdfXyHScfV0m
 YbDX0dr/uzzBLLxcMqUmS2nXWoNh/gNLjVF51GCtERoLfk1ic2VLm9t84vNudb9HB+9x
 wVepGG+cKjX7iiePJYdpSFPjTp0sStFO4xUDnJdYP3nIW1/ue9FcGCO66MK6Mdsnb//B
 /HxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797629826; x=1798234626;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kTqzpvnR6eh+YRo5dCTF6Toy9btNOfq5zmGM7txqkFA=;
 b=l9vrlaEFWNojEl2CK/s2XwdEWS7bKyij7yNml5tKMqYaoYf5lUyFFGyn9T2BXt2K2X
 +xX0ilbPOVwAhyNwgRgNVFzYGFOjlWGIcCTcU0B9MkdTTpK6rG/Qc/kh8TVseaYhPFAt
 /qIHBru8jZ1sByW7PWBCYpexLewIm+oW+y10dNjNNfRCMe8OAqMFAvQzz2Q9SXRserO4
 loiXd7vCWa2s/UnGXURnpZrbcwCkZSNUWgcezLz4Kvbc/s8xREDuzp5vW+KyFNI847Cq
 krzm9RbgV0pHQ9N1Qnxt1vAVRncVBu5wOi7ZwVHoCGGF4NcJHpdHNo9LuJF2/Q5N3E68
 +7dA==
X-Gm-Message-State: AB4q+uFg+OuxMOSzlio4i1eAsfrTL+wvM3bZ92HSXfbYDAGTF66mZvOr
 AG5ljU9SfDvJ0NRH3htAjdC3P4RI3ygx0hqLeKFjU8amlPE+3mOi3UzffypMsuYRZVCDZtW/KFX
 ozGqhgoHYg7R1yU3oKvThSVp9Ng==
X-Received: from plbjx3.prod.google.com ([2002:a17:903:1383:b0:2f5:6d1a:22db])
 (user=jtranoleary job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:c94b:b0:2f1:950d:f7df with SMTP id
 d9443c01a7336-2f56b3e3391mr34536405ad.1.1797629825953; 
 Fri, 18 Dec 2026 13:37:05 -0800 (PST)
Date: Fri, 18 Dec 2026 21:36:42 +0000
In-Reply-To: <20261027185420.724684-1-jtranoleary@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261027185420.724684-1-jtranoleary@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218213656.1138869-1-jtranoleary@google.com>
Subject: [PATCH v2 00/10] net/gve: support proactive device reset
From: "Jasper Tran O'Leary" <jtranoleary@google.com>
To: joshwash@google.com
Cc: dev@dpdk.org, stephen@networkplumber.org, 
 "Jasper Tran O'Leary" <jtranoleary@google.com>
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
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for proactive device reset
(RTE_ETH_ERROR_HANDLE_MODE_PROACTIVE) to the GVE driver, superseding the
previous passive reset convention for device-initiated resets while
keeping application-initiated resets via rte_eth_dev_reset() supported.
When the device requests a reset on a started port, the driver
automatically recovers the control plane and recreates Rx and Tx queues
without requiring the application to manually reconfigure or restart the
port.

To support automatic recovery safely while traffic is running, this
series:
- Fixes a pre-existing leak of the flow subsystem on device init
  failure.
- Saves Rx and Tx queue setup parameters and alternates queue memzone
  names across reset generations so replacement queues can be allocated
  before retiring old queue memory.
- Defers freeing retired queue memory ("zombie" queues) until after a
  grace period so concurrent datapath threads can safely drain after
  packet burst functions are redirected to dummy handlers.
- Splits device resource setup and teardown into host memory allocation
  and hardware configuration so host DMA memory can be retained across
  resets and re-registered with the device.
- Keeps the admin queue lock for the lifetime of the device and fails
  admin queue commands cleanly while the admin queue is down, so the
  control plane can be torn down and rebuilt from the driver's own
  thread.
- Adds a non-recursive reset mutex and moves device status polling off
  the shared DPDK alarm/interrupt thread onto a dedicated control thread
  running while the port is started.
- Implements proactive recovery and emits the standard DPDK recovery
  lifecycle events (RTE_ETH_EVENT_ERR_RECOVERING,
  RTE_ETH_EVENT_RECOVERY_SUCCESS, and RTE_ETH_EVENT_RECOVERY_FAILED).

v2:
- Rebase onto latest dpdk-next-net.
- Separate application-initiated rte_eth_dev_reset() (leaves the port
  stopped and unconfigured) from proactive recovery on a started port;
  free the control plane before the queues in gve_dev_reset().
- Run the device status polling thread only while the port is started,
  sleeping one poll interval before the first check, deferring recovery
  until fast-path ops are installed, and using an atomic run flag.
- Recreate queues before retiring the old ones using two-generation
  memzone names, redirect tx_pkt_prepare alongside burst handlers,
  update link status atomically, track QPL registration, carry over
  queue statistics, and free retired queues on stop or prior to reuse.
- Keep the admin queue lock for the device lifetime and fail commands
  with -ENODEV while the admin queue is down.
- Guard RSS and flow rule operations with a non-recursive reset mutex
  (returning EBUSY during a reset), preserve RSS and MTU across
  recovery, and tear down and re-initialize the flow subsystem so
  software state matches hardware.
- Update documentation and release notes for proactive recovery
  semantics, retained state, callback restrictions, and mempool sizing.

Jasper Tran O'Leary (9):
  net/gve: free flow subsystem on dev init failure
  net/gve: snapshot queue configurations
  net/gve: add deferred queue memory reclamation
  net/gve: separate device resource alloc and config
  net/gve: add dedicated mutex for device reset
  net/gve: keep admin queue lock for the device lifetime
  net/gve: add check for device reset to AQ ctrl ops
  net/gve: implement proactive device reset
  net/gve: remove unused device reset parameter

Joshua Washington (1):
  net/gve: move dev status poller to its own thread

 doc/guides/nics/gve.rst                |  109 ++-
 doc/guides/rel_notes/release_27_03.rst |    7 +-
 drivers/net/gve/base/gve_adminq.c      |   62 +-
 drivers/net/gve/gve_ethdev.c           | 1123 +++++++++++++++++++-----
 drivers/net/gve/gve_ethdev.h           |  109 ++-
 drivers/net/gve/gve_flow_rule.c        |  105 ++-
 drivers/net/gve/gve_rx.c               |   92 +-
 drivers/net/gve/gve_rx_dqo.c           |   93 +-
 drivers/net/gve/gve_tx.c               |   85 +-
 drivers/net/gve/gve_tx_dqo.c           |   89 +-
 10 files changed, 1513 insertions(+), 361 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog


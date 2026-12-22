Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFA0606A333
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 00:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=guY6jdYe
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 83AAE401BD;
	Tue, 22 Dec 2026 01:15:18 +0100 (CET)
Received: from mail-pg1-x545.google.com (mail-pg1-x545.google.com
 [IPv6:2607:f8b0:4864:20::545])
 by mails.dpdk.org (Postfix) with ESMTPS id 7DEEA401BC
 for <dev@dpdk.org>; Tue, 22 Dec 2026 01:15:17 +0100 (CET)
Received: by mail-pg1-x545.google.com with SMTP id
 41be03b00d2f7-ce4049e7ab8so183918a12.3
 for <dev@dpdk.org>; Mon, 21 Dec 2026 16:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797898516; x=1798503316; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=e4RA5Zfa0YE9BaiosBBV0Q4/zZXGZp9kI0dDWNe/Ock=;
 b=guY6jdYeGjp3P1TJ6MKeuScR5qGFFZ20PU/8GjJ/xrylRbsZgcF4IfHo3VXTxQjShn
 5UHBm+Fz9Tm6Kt5CxcmfpOWGu+tHlZutJkM29lA/42DVy+5U/vJ/vut/wdpIKX5j7l+r
 yvbNTBGOj5hgQTN/JHVJqQPgNaTpHDFKIRVcplkmhS6jlBOXIZyAw8EBvm5ij2ZkprOB
 8lHfXxfzc0+RIJqJt2R/owylHhJx5XcTFNYA4D9yNQ5EXTzOYr3Tk+CJH0auAGmuMZOb
 OLzBFFUs9v1154yzox8FaRVAXRWb+0TKeRKTvm5ziRozq8+DLCK/jf8bOLHU7uukyFO9
 cd5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797898516; x=1798503316;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e4RA5Zfa0YE9BaiosBBV0Q4/zZXGZp9kI0dDWNe/Ock=;
 b=l6WuWMqLK065uy3Aa+bgqhuw53w6WaeovDP6iqSzKMzNj0Zp72Fw2/q2GaNaInZIcK
 XcNPb07BF/zDrne5LO/7H6touzQnK5hOvqlasDMW5N7A8c1eqplTZYrcuhWguMUC8yG+
 pSDL7PIuPEZctqAZQ4Gx2pi6bKrJ90GJQqUw0mp4WLlZKKa/gEI5SSqRT/C6HGs0nnXG
 U1DFGMnGLS81lSMEbQgczK8QDekm6zslQsVO8AYlOq6HxbqFwHmgidnAqbNO70Oyh/up
 o6GJIx0S9v0n51wooqzdGzFB74zSsQhnNuJFZ42sMRiUNV7BQw4RBcUiKExIKDYsdaPT
 BmQA==
X-Gm-Message-State: AB4q+uECAWRp9dXRTkxq7SHBC/buqf1v6y+0QPdtDpA4dLT8zOJB0UZo
 H+aGwoC3IcxSzPR9bDSaTbTk9cFz8/AqgmtILpDZKHM1cua4LQdkZlO2Dynj/oL+oR34Dc3jFfR
 aWZDKK0mLAfUC63ejqxDU4O2OQoiGnT+3cNiyNcgQP8CRZ9BDmcJjbTeqz9KUVGCcD1GAhtAAtZ
 evXSAmE9Z00ncGKv81AjSK1nw+o8O8ErOhyK6KFCk1kmxeSspQgQ==
X-Received: from pgaa28-n1.prod.google.com
 ([2002:a05:6a02:649c:10b0:ce1:c02f:872f])
 (user=jtranoleary job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:8216:b0:425:5a43:3c13 with SMTP id
 adf61e73a8af0-430daddbe7emr384390637.6.1797898515352; 
 Mon, 21 Dec 2026 16:15:15 -0800 (PST)
Date: Tue, 22 Dec 2026 00:15:00 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222001513.3953229-1-jtranoleary@google.com>
Subject: [PATCH v3 00/10] net/gve: support proactive device reset
From: "Jasper Tran O'Leary" <jtranoleary@google.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, 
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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

v3:
- Inline adminq_lock acquisition in base/gve_adminq.c instead of a
  split-lock helper to satisfy Clang -Wthread-safety-analysis on FreeBSD.
- Release the control plane before flow and device resource teardown in
  gve_internal_recover_device() and gve_dev_reset(), skipping AdminQ
  teardown commands when the admin queue is already down.
- Clarify the active_flows handle validation comment in
  gve_destroy_flow_rule_locked().
- Move device status thread state into process-private memory and sleep
  using pthread_cond_timedwait() on a CLOCK_MONOTONIC condition variable
  for immediate stop/reset/close wakeup (also exiting cleanly on failed
  recovery and removing the RTE_ATOMIC(uint32_t) run flag flagged by
  checkpatch).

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
 drivers/net/gve/base/gve_adminq.c      |   48 +-
 drivers/net/gve/gve_ethdev.c           | 1185 +++++++++++++++++++-----
 drivers/net/gve/gve_ethdev.h           |   93 +-
 drivers/net/gve/gve_flow_rule.c        |  122 ++-
 drivers/net/gve/gve_rx.c               |   92 +-
 drivers/net/gve/gve_rx_dqo.c           |   93 +-
 drivers/net/gve/gve_tx.c               |   85 +-
 drivers/net/gve/gve_tx_dqo.c           |   89 +-
 10 files changed, 1561 insertions(+), 362 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog


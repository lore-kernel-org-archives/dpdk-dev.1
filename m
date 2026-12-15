Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29036606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 22:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=QyrjOeN8
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4E6EB4018A;
	Tue, 15 Dec 2026 23:03:48 +0100 (CET)
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [212.27.42.1])
 by mails.dpdk.org (Postfix) with ESMTPS id 7869040169;
 Tue, 15 Dec 2026 23:03:47 +0100 (CET)
Received: from [127.0.1.1] (unknown [91.160.0.144])
 (Authenticated sender: vjardin@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPSA id 2425FB0053E;
 Tue, 15 Dec 2026 23:03:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1797372227;
 bh=Pgqh9sTAwXE8u6Wel1yUvgyLZMUmVBTeomYQtJmtVqY=;
 h=From:Subject:Date:To:Cc:From;
 b=QyrjOeN8XRJZW2j6HeXNcj30RRGh2iBF2AdW5NzxjWQPaXQDRxs6Yksg9auJUEIjj
 pz2H7RV/55zk6Q0+drUBJVRoD/1QMKWSX1tKmjnbEha4dqTKtJq4Dx98IWcSNhEMUx
 RosSAw2P8Z+rFc3WfyoGMZW9E3ejiKJl6mTnhwMV5jBhc0YeO81qjHmwHe9Pqz/UT1
 YoYf9g9jzC2OtjzBEsg9Ihz3NbDr6F24jDL9QTaTYQXxdkQBShwlGjALXf+FFfKUhf
 NWiDqIQr2VfbPN4coEARZ3rSswcClCiiiabrGCXytozQtlNuZK9lzBPW9yiu22zga0
 wLIoWD7Pgmhdg==
From: Vincent Jardin <vjardin@free.fr>
Subject: [PATCH 0/2] interrupts: fix Rx interrupt of a queue that moves to
 another thread
Date: Tue, 15 Dec 2026 23:03:28 +0100
Message-Id: <20261215-intr-rx-ctl-epfd-v1-0-c66172ce00a5@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADC5IWsC/yXMQQqDMBBA0avIrB0wQ43SqxQXGkc7RVKZxCIE7
 26qy7f4P0FgFQ7wLBIo/yTI12eYsgD37v3MKGM2UEXWkKlRfFTUHV1ckNdpxIYG29v6QW3VQM5
 W5Un2a/nqbodt+LCL/w8cxwld5xk8dAAAAA==
To: dev@dpdk.org
Cc: Harman Kalra <hkalra@marvell.com>, 
 Nicolas Chautru <nicolas.chautru@intel.com>, 
 Thomas Monjalon <thomas@monjalon.net>, 
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>, 
 Cunming Liang <cunming.liang@intel.com>, Danny Zhou <danny.zhou@intel.com>, 
 Maxime Leroy <maxime@leroys.fr>, David Marchand <david.marchand@redhat.com>, 
 Robin Jarry <rjarry@redhat.com>, Vincent Jardin <vjardin@free.fr>, 
 stable@dpdk.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797372213; l=1998;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=Pgqh9sTAwXE8u6Wel1yUvgyLZMUmVBTeomYQtJmtVqY=;
 b=1q0U9Zy+QEYEDyN9vcvfkkcnBXrGiL8Gf+D2t4cxp3v1sP/FmQigP+MWX2BlQGrqTxmdK6RHC
 HujzmB2XnKLBC5DToh22lH8/lRy6UGluj+YtTPabwcJ3+irjjXTqAFR
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

grout, a router built on DPDK (https://github.com/DPDK/grout), has an
adaptive mode in which an idle worker sleeps in epoll on the Rx
interrupts of its queues.

When a queue moves to another worker, after a change of the queue
affinity or of the datapath CPUs, the new worker adds the vector
of the queue to its own epoll instance with
rte_eth_dev_rx_intr_ctl_q().

That call did return 0, but the vector stayed in the epoll instance of the
former worker: the new worker was never woken up for the queue, and
polled it only when something else woke it up.

Patch 1: returns -EBUSY for a vector that is in another epoll instance,
so that the caller deletes it there, then adds it to its own.

Patch 2: provide to each vector of a shared fd, such as the Rx queues
of a dpaa2 portal, its own epoll entry, so that deleting one vector
leaves the others registered. Thanks Maxime Leroy for those comments.

See: https://github.com/DPDK/grout/pull/838

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
Vincent Jardin (2):
      interrupts: report a vector in another epoll instance
      interrupts: keep the vectors that share an FD

 app/test/test_interrupts.c             | 102 +++++++++++++++++++++++++++++++++
 doc/guides/rel_notes/release_27_03.rst |   8 +++
 lib/bbdev/rte_bbdev.c                  |   7 ++-
 lib/bbdev/rte_bbdev.h                  |   2 +
 lib/eal/common/eal_common_interrupts.c |  48 ++++++++++++++++
 lib/eal/common/eal_interrupts.h        |   1 +
 lib/eal/common/eal_private.h           |  18 ++++++
 lib/eal/include/rte_interrupts.h       |   3 +
 lib/eal/linux/eal_interrupts.c         |  66 ++++++++++++++++++---
 lib/ethdev/rte_ethdev.c                |   7 ++-
 lib/ethdev/rte_ethdev.h                |   2 +
 11 files changed, 250 insertions(+), 14 deletions(-)
---
base-commit: ddb3b0c47d172d951b1b3660e8acd754a6a92eb0
change-id: 20261215-intr-rx-ctl-epfd-72b6a6542807

Best regards,
-- 
Vincent Jardin <vjardin@free.fr>


Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F0A606B51E
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 14:54:24 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 78DD8406B6;
	Wed,  9 Dec 2026 15:54:21 +0100 (CET)
Received: from tortuga.telka.sk (tortuga.telka.sk [185.14.234.118])
 by mails.dpdk.org (Postfix) with ESMTPS id 1E9A940281
 for <dev@dpdk.org>; Wed,  9 Dec 2026 15:54:20 +0100 (CET)
Received: (qmail 18715 invoked from network); 9 Dec 2026 14:54:19 -0000
Received: from il-bld.in.telka.sk (HELO il-bld.localdomain) (il-bld@10.0.0.17)
 by tortuga.telka.sk with ESMTPSA (DHE-RSA-AES256-GCM-SHA384
 encrypted); 9 Dec 2026 14:54:19 -0000
Received: by il-bld.localdomain (Postfix, from userid 5001)
 id 50D1D133AF; Wed, 09 Dec 2026 15:54:19 +0100 (CET)
From: marcel@telka.sk
To: thomas@monjalon.net,
	andrew.rybchenko@oktetlabs.ru
Cc: dev@dpdk.org,
	Marcel Telka <marcel@telka.sk>,
	stable@dpdk.org
Subject: [PATCH] ethdev: fix race in rte_eth_dev_get_name_by_port()
Date: Wed,  9 Dec 2026 15:53:36 +0100
Message-ID: <20261209145337.663357-1-marcel@telka.sk>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Marcel Telka <marcel@telka.sk>

RTE_ETH_VALID_PORTID_OR_ERR_RET() checks port_id before
rte_mcfg_ethdev_get_lock() is acquired, so it races with a concurrent
rte_eth_dev_close() -> rte_eth_dev_release_port(), which performs the
following under that same lock: sets state to RTE_ETH_DEV_UNUSED,
zeroes the port's rte_eth_dev_data, and, if it was the last allocated
port, frees the whole shared memzone and sets eth_dev_shared_data
itself to NULL.

If the unsynchronized check passes an instant before such a close
completes, the subsequent read under the lock observes data that has
already changed: either this port's own name has been zeroed (the
function wrongly returns success with an empty name instead of
-ENODEV), or, when it was the last port, eth_dev_shared_data is NULL
and the read crashes.

Re-check port validity inside the lock, right before the read, since
the state write and the later data invalidation both happen within
rte_eth_dev_release_port()'s single locked section: a lock holder that
observes one is guaranteed to also observe the other.

Bugzilla ID: 2176
Fixes: 5fa337858df6 ("ethdev: protect shared memory accesses under one lock")
Cc: stable@dpdk.org

Signed-off-by: Marcel Telka <marcel@telka.sk>
---
 lib/ethdev/rte_ethdev.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/ethdev/rte_ethdev.c b/lib/ethdev/rte_ethdev.c
index 13c82a2783..ecfc39ea41 100644
--- a/lib/ethdev/rte_ethdev.c
+++ b/lib/ethdev/rte_ethdev.c
@@ -731,6 +731,13 @@ rte_eth_dev_get_name_by_port(uint16_t port_id, char *name, size_t size)
 	}
 
 	rte_spinlock_lock(rte_mcfg_ethdev_get_lock());
+
+	/* Re-check under the lock: a concurrent close may have just invalidated the port. */
+	if (!rte_eth_dev_is_valid_port(port_id)) {
+		rte_spinlock_unlock(rte_mcfg_ethdev_get_lock());
+		return -ENODEV;
+	}
+
 	/*
 	 * Use the shared data name rather than rte_eth_devices[].data->name
 	 * because vdev drivers may overwrite the per-process data pointer.

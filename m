Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDFF606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:32:37 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B192540E13;
	Thu, 10 Dec 2026 14:32:34 +0100 (CET)
Received: from tortuga.telka.sk (tortuga.telka.sk [185.14.234.118])
 by mails.dpdk.org (Postfix) with ESMTPS id C47414029E
 for <dev@dpdk.org>; Thu, 10 Dec 2026 14:32:32 +0100 (CET)
Received: (qmail 13392 invoked from network); 10 Dec 2026 13:32:32 -0000
Received: from il-bld.in.telka.sk (HELO il-bld.localdomain) (il-bld@10.0.0.17)
 by tortuga.telka.sk with ESMTPSA (DHE-RSA-AES256-GCM-SHA384
 encrypted); 10 Dec 2026 13:32:32 -0000
Received: by il-bld.localdomain (Postfix, from userid 5001)
 id DFFBD60134; Thu, 10 Dec 2026 14:32:31 +0100 (CET)
From: Marcel Telka <marcel@telka.sk>
To: thomas@monjalon.net,
	andrew.rybchenko@oktetlabs.ru
Cc: dev@dpdk.org,
	Marcel Telka <marcel@telka.sk>,
	stable@dpdk.org
Subject: [PATCH] ethdev: fix race in rte_eth_find_next_owned_by()
Date: Thu, 10 Dec 2026 14:32:27 +0100
Message-ID: <20261210133227.2833-1-marcel@telka.sk>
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

rte_eth_find_next() checks a port's state with no lock held, and
rte_eth_find_next_owned_by() then dereferences
rte_eth_devices[port_id].data->owner.id, also with no lock. A
concurrent rte_eth_dev_close() -> rte_eth_dev_release_port() sets
state to RTE_ETH_DEV_UNUSED and later nulls data, both under
rte_mcfg_ethdev_get_lock() in one locked transaction.

If the unsynchronized state check passes an instant before such a
close completes, the owner.id dereference that follows can land on
a port whose data has already been set to NULL, crashing.

Bugzilla ID: 2276
Fixes: 5b7ba31148a8 ("ethdev: add port ownership")
Cc: stable@dpdk.org

Signed-off-by: Marcel Telka <marcel@telka.sk>
---
 lib/ethdev/rte_ethdev.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/ethdev/rte_ethdev.c b/lib/ethdev/rte_ethdev.c
index 13c82a2783..ba58c64225 100644
--- a/lib/ethdev/rte_ethdev.c
+++ b/lib/ethdev/rte_ethdev.c
@@ -436,11 +436,15 @@ RTE_EXPORT_SYMBOL(rte_eth_find_next_owned_by)
 uint64_t
 rte_eth_find_next_owned_by(uint16_t port_id, const uint64_t owner_id)
 {
+	rte_spinlock_lock(rte_mcfg_ethdev_get_lock());
+
 	port_id = rte_eth_find_next(port_id);
 	while (port_id < RTE_MAX_ETHPORTS &&
 			rte_eth_devices[port_id].data->owner.id != owner_id)
 		port_id = rte_eth_find_next(port_id + 1);
 
+	rte_spinlock_unlock(rte_mcfg_ethdev_get_lock());
+
 	rte_eth_trace_find_next_owned_by(port_id, owner_id);
 
 	return port_id;

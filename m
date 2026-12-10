Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13221606A325
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 15:31:22 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B28414029E;
	Thu, 10 Dec 2026 16:31:20 +0100 (CET)
Received: from tortuga.telka.sk (tortuga.telka.sk [185.14.234.118])
 by mails.dpdk.org (Postfix) with ESMTPS id D17DC40041
 for <dev@dpdk.org>; Thu, 10 Dec 2026 16:31:19 +0100 (CET)
Received: (qmail 9852 invoked from network); 10 Dec 2026 15:31:19 -0000
Received: from il-bld.in.telka.sk (HELO il-bld.localdomain) (il-bld@10.0.0.17)
 by tortuga.telka.sk with ESMTPSA (DHE-RSA-AES256-GCM-SHA384
 encrypted); 10 Dec 2026 15:31:19 -0000
Received: by il-bld.localdomain (Postfix, from userid 5001)
 id 20BCD60582; Thu, 10 Dec 2026 16:31:19 +0100 (CET)
From: Marcel Telka <marcel@telka.sk>
To: thomas@monjalon.net,
	andrew.rybchenko@oktetlabs.ru
Cc: dev@dpdk.org,
	Marcel Telka <marcel@telka.sk>,
	stable@dpdk.org
Subject: [PATCH] ethdev: fix race in rte_eth_dev_get_module_eeprom()
Date: Thu, 10 Dec 2026 16:31:14 +0100
Message-ID: <20261210153114.11333-1-marcel@telka.sk>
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

RTE_ETH_VALID_PORTID_OR_ERR_RET() checked port_id with no lock held,
and the dev->dev_ops->get_module_eeprom dereference that followed was
also unsynchronized. A concurrent rte_eth_dev_close() ->
rte_eth_dev_release_port() sets dev_ops to NULL under
rte_mcfg_ethdev_get_lock(), in the same locked transaction as the
state change the leading check relies on.

If the unsynchronized check passes an instant before such a close
completes, the dev_ops dereference that follows can land on a port
whose dev_ops has already been set to NULL, crashing.

Bugzilla ID: 2279
Fixes: 3a18c44b45df ("ethdev: add access to EEPROM")
Cc: stable@dpdk.org

Signed-off-by: Marcel Telka <marcel@telka.sk>
---
 lib/ethdev/rte_ethdev.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/lib/ethdev/rte_ethdev.c b/lib/ethdev/rte_ethdev.c
index 13c82a2783..a299155cf7 100644
--- a/lib/ethdev/rte_ethdev.c
+++ b/lib/ethdev/rte_ethdev.c
@@ -7024,11 +7024,9 @@ rte_eth_dev_get_module_eeprom(uint16_t port_id,
 			      struct rte_dev_eeprom_info *info)
 {
 	struct rte_eth_dev *dev;
+	eth_get_module_eeprom_t get_module_eeprom;
 	int ret;
 
-	RTE_ETH_VALID_PORTID_OR_ERR_RET(port_id, -ENODEV);
-	dev = &rte_eth_devices[port_id];
-
 	if (info == NULL) {
 		RTE_ETHDEV_LOG_LINE(ERR,
 			"Cannot get ethdev port %u module EEPROM info to NULL",
@@ -7050,9 +7048,19 @@ rte_eth_dev_get_module_eeprom(uint16_t port_id,
 		return -EINVAL;
 	}
 
-	if (dev->dev_ops->get_module_eeprom == NULL)
+	rte_spinlock_lock(rte_mcfg_ethdev_get_lock());
+	if (!rte_eth_dev_is_valid_port(port_id)) {
+		rte_spinlock_unlock(rte_mcfg_ethdev_get_lock());
+		RTE_ETHDEV_LOG_LINE(ERR, "Invalid port_id=%u", port_id);
+		return -ENODEV;
+	}
+	dev = &rte_eth_devices[port_id];
+	get_module_eeprom = dev->dev_ops->get_module_eeprom;
+	rte_spinlock_unlock(rte_mcfg_ethdev_get_lock());
+
+	if (get_module_eeprom == NULL)
 		return -ENOTSUP;
-	ret = dev->dev_ops->get_module_eeprom(dev, info);
+	ret = get_module_eeprom(dev, info);
 
 	rte_ethdev_trace_get_module_eeprom(port_id, info, ret);
 
